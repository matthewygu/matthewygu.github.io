# Page authoring: lets Markdown pages use LaTeX math and plain images
# without any extra markup.
#
#   Math     $x^2$ inline, $$ ... $$ on its own lines for display math,
#            exactly as in LaTeX. Write \$ for a literal dollar sign.
#            Prices like "$5 or $10" are left alone.
#            KaTeX (in _includes/head.html) is only loaded on pages that
#            actually contain math.
#
#   Images   An image on its own line becomes a figure. An *italic line*
#            directly under it (or under a <video>) becomes its caption.
#   Groups   Several images on one line sit side by side, at equal heights,
#            on every screen. A style line under them changes that:
#              {: .slides}  one image at a time, with left/right arrows
#              {: .stack}   side by side on computers, stacked on phones
#              {: width="60%"}  the whole group at that width, centered
#            (combine them: {: .stack width="60%"})
#            ![Plots](plots.pdf#pages) shows every page of a PDF as slides
#            (#pages=2-4 for some of them).
#   Videos   ![What it shows](demo.mp4) works like an image (caption, sizes,
#            groups, slides). It plays silently on loop while on screen,
#            like a GIF. Settings go on the style line or right after it:
#              autoplay="no"  waits for a click (controls and sound on)
#              controls="yes" loop="no" muted="no"
#              speed="2"  start="3" end="8" (seconds)  poster="frame.jpg"
#   Tables   An *italic line* after a table (with a blank line between)
#            becomes the table's caption. {: width="60%"} on the line right
#            under the table sets its width (centered); phones show it full.
#
# You shouldn't need to edit this file.

require "strscan"
require "open3"

module PageAuthoring
  MARKDOWN_EXTS = %w[.md .markdown].freeze

  def self.markdown?(doc)
    MARKDOWN_EXTS.include?(doc.extname.to_s.downcase)
  end

  # ---------------------------------------------------------------
  # Math: rewrite LaTeX-style delimiters into the $$...$$ form that
  # kramdown protects from Markdown processing. kramdown then emits
  # \( \) and \[ \], which KaTeX renders in the browser.
  # ---------------------------------------------------------------
  module Math
    FENCE = /\A[ \t]*(`{3,}|~{3,})/  # any indent: fences inside list items count too

    # Single-dollar inline math. Same rules as Pandoc: no space just
    # inside the dollars, and the closing $ is not followed by a digit.
    INLINE = /\$(?=[^\s$])((?:\\.|[^\\$])+?)(?<=[^\s\\])\$(?!\d)/m
    DISPLAY = /\$\$(.+?)\$\$/m
    CODE_SPAN = /(`+)(.+?)(?<!`)\1(?!`)/m
    COMMENT = /<!--.*?-->|\{%-?\s*comment\s*-?%\}.*?\{%-?\s*endcomment\s*-?%\}/m

    module_function

    # Returns [new_text, found_math?]
    # Style lines are forgiving: {:width = "50%"}, {: width="50%" } and
    # {: width=“50%”} (curly quotes, as a Mac may type them) all mean
    # {: width="50%"}. Written exactly, kramdown would drop them silently.
    STYLE_LINE = /\A([ \t]*)\{:\s*([^{}]*?)\s*\}[ \t]*(\r?\n)?\z/
    STYLE_AFTER_IMAGE = /(!\[[^\]]*\]\([^)]*\))\{:\s*([^{}]*?)\s*\}/

    def tidy_attrs(attrs)
      attrs.tr("“”", '""').tr("‘’", "''").gsub(/\s*=\s*/, "=")
    end

    def tidy_style(line)
      if (m = line.match(STYLE_LINE))
        "#{m[1]}{: #{tidy_attrs(m[2])}}#{m[3]}"
      else
        line.gsub(STYLE_AFTER_IMAGE) { "#{Regexp.last_match(1)}{: #{tidy_attrs(Regexp.last_match(2))}}" }
      end
    end

    def normalize(text)
      out = +""
      prose = +""
      fence = nil
      found = false

      text.each_line do |line|
        if fence
          out << line
          fence = nil if line.match?(/\A[ \t]*#{Regexp.escape(fence[0])}{#{fence.length},}\s*$/)
        elsif (m = line.match(FENCE))
          converted, hit = convert(prose)
          out << converted
          found ||= hit
          prose = +""
          fence = m[1]
          out << line
        else
          prose << tidy_style(line)
        end
      end

      converted, hit = convert(prose)
      out << converted
      [out, found || hit]
    end

    def convert(text)
      s = StringScanner.new(text)
      out = +""
      found = false

      until s.eos?
        if s.scan(/\\[\\$]/) # escaped \ or $: keep as written
          out << s.matched
        elsif s.scan(CODE_SPAN) || s.scan(COMMENT) # code and comments: never math
          out << s.matched
        elsif s.scan(DISPLAY)
          found = true
          display_block(out, s, s[1])
        elsif (start = s.pos) && s.scan(INLINE)
          if s[1].match?(/\n[ \t]*\n/) # never span a paragraph break
            s.pos = start
            out << s.getch
          else
            found = true
            out << protect("$$#{s[1]}$$")
          end
        else
          out << s.getch
        end
      end

      [out, found]
    end

    # $$ ... $$ written on its own line(s) is display math, as in LaTeX.
    # kramdown only treats it that way when it is its own paragraph, so
    # add the blank lines around it if they are missing.
    def display_block(out, s, body)
      math = protect("$$#{body}$$")
      at_line_start = out.empty? || out.match?(/\n[ \t]*\z/)
      ends_line = s.check(/[ \t]*(\n|\z)/)

      unless at_line_start && ends_line
        out << math # mid-sentence $$...$$: leave it inline
        return
      end

      indent = out[/[ \t]*\z/]
      out.sub!(/[ \t]*\z/, "")
      out << "\n" unless out.empty? || out.end_with?("\n\n")
      out << indent << math
      out << "\n" unless s.check(/[ \t]*\n[ \t]*(\n|\z)|[ \t]*\z/)
    end

    # Liquid runs before Markdown, so math containing {{ or {% would be
    # read as a Liquid tag. Shield it.
    def protect(math)
      math.match?(/\{[{%]/) ? "{% raw %}#{math}{% endraw %}" : math
    end
  end

  # ---------------------------------------------------------------
  # Figures: <p><img></p>            -> <figure><img></figure>
  #          <p><img><br><em>c</em></p> -> ...with <figcaption>c</figcaption>
  #          <video></video> + <p><em>c</em></p> -> same, for video
  # ---------------------------------------------------------------
  module Figures
    IMG = %r{(?:<a\b[^>]*>\s*)?<img\b[^>]*>(?:\s*</a>)?}
    # A caption is one italic line and nothing else (no second </em> inside).
    CAPTION = %r{<em>((?:(?!</em>).)*)</em>}m
    # One image, maybe with a style line under it ({: width="50%"}) and a
    # caption: in the same paragraph, or (after a style line) the next one.
    IMAGE_PARA = %r{<p((?:\s+[a-z-]+="[^"]*")*)>\s*(#{IMG})\s*(?:(?:<br\s*/?>)?\s*#{CAPTION}\s*)?</p>(?:(\s*)<p>\s*#{CAPTION}\s*</p>)?}m
    # Directly under the video (one line break); after a blank line it's a normal paragraph.
    VIDEO_CAPTION = %r{^(<video\b[^>]*>(?:(?!</video>).)*</video>)[ \t]*\n<p>\s*#{CAPTION}\s*</p>}m
    # A table, then (optionally) a paragraph that is only an italic line.
    TABLE_CAPTION = %r{(<table\b(?:(?!</table>).)*</table>)(?:\s*<p>\s*#{CAPTION}\s*</p>)?}m

    # A paragraph of two or more images (on one line, or on lines with no
    # blank line between), maybe with a style class from {: .slides} and a
    # caption: in the same paragraph, or (after a style line) the next one.
    GROUP_PARA = %r{<p((?:\s+[a-z-]+="[^"]*")*)>\s*(#{IMG}(?:\s*(?:<br\s*/?>)?\s*#{IMG})+)\s*(?:(?:<br\s*/?>)?\s*#{CAPTION}\s*)?</p>(?:(\s*)<p>\s*#{CAPTION}\s*</p>)?}m
    PDF_PAGES = %r{<img\b[^>]*?\bsrc="([^"]+?\.pdf)#pages(?:=([0-9,\- ]+))?"[^>]*>}i

    module_function

    SIZE_ATTR = /\s(width|height)="([^"]+)"/

    def apply(html, doc = nil)
      html = html.gsub(/<img\b[^>]*>/) { |img| sized(img) }
      html = html.gsub(PDF_PAGES) { pdf_pages(Regexp.last_match(0), Regexp.last_match(1), Regexp.last_match(2), doc) }
      html = html.gsub(GROUP_PARA) do
        m = Regexp.last_match
        attrs = m[1].to_s
        classes = attrs[/\sclass="([^"]*)"/, 1].to_s.split
        width = attrs[/\swidth="([^"]*)"/, 1]
        items = m[2].scan(IMG).map { |i| with_video_settings(i, attrs) }
        caption = m[3]
        trailing = m[5]
        # A caption paragraph after a style line belongs to the group too.
        if trailing && caption.nil? && !attrs.strip.empty?
          caption = trailing
          trailing = nil
        end
        out = group(items, classes, caption, width)
        trailing ? out + m[4].to_s + "<p><em>#{trailing}</em></p>" : out
      end
      html = html.gsub(IMAGE_PARA) do
        m = Regexp.last_match
        attrs = m[1].to_s
        img = m[2]
        caption = m[3]
        trailing = m[5]
        width = attrs[/\swidth="([^"]*)"/, 1]
        # A style line's width sizes the image itself, the same as writing
        # {: width="50%"} right after it; a caption after a style line belongs
        # to the image too.
        img = sized(img.sub(/<img\b/, %(<img width="#{width}"))) if width && img !~ /\swidth="/
        img = with_video_settings(img, attrs)
        # Classes on the style line ({: .pixel}) belong on the image.
        if (cls = attrs[/\sclass="([^"]*)"/, 1])
          img = if img =~ /<img\b[^>]*\sclass="/
                  img.sub(/(<img\b[^>]*\sclass=")/) { "#{Regexp.last_match(1)}#{cls} " }
                else
                  img.sub(/<img\b/, %(<img class="#{cls}"))
                end
        end
        if trailing && caption.nil? && !attrs.strip.empty?
          caption = trailing
          trailing = nil
        end
        out = figure(lazy(img), caption)
        # A width you set sizes the figure itself (the image then fills it), so
        # the caption follows the image's width, as it does for groups and
        # tables. (Height-only sizes stay on the image.)
        if (w = img[/\sstyle="width:\s*([^;"]+);?"/, 1]) && img !~ /<a\b/
          bare = img.sub(/\sstyle="[^"]*"/, "").sub(/\swidth="[^"]*"/, "")
          out = figure(lazy(bare), caption).sub("<figure>", %(<figure class="sized-img" style="width: #{w}; margin-left: auto; margin-right: auto">))
        end
        trailing ? out + m[4].to_s + "<p><em>#{trailing}</em></p>" : out
      end
      html = html.gsub(VIDEO_CAPTION) { figure(Regexp.last_match(1), Regexp.last_match(2)) }
      html = html.gsub(TABLE_CAPTION) { table_figure(Regexp.last_match(1), Regexp.last_match(2)) }
      html.gsub(VIDEO_IMG) { video(Regexp.last_match(0)) }
    end

    # ---- Videos written like images ----------------------------------
    VIDEO_IMG = %r{<img\b[^>]*?\ssrc="[^"]+?\.(?:mp4|webm|mov|m4v)(?:[?#][^"]*)?"[^>]*>}i
    VIDEO_SETTINGS = %w[autoplay controls loop muted speed start end poster].freeze

    # A style line's video settings (speed="2"...) go onto the video itself.
    def with_video_settings(img, attrs)
      return img unless img =~ VIDEO_IMG
      attrs.to_s.scan(/\s([a-z-]+)="([^"]*)"/).each do |key, value|
        next unless VIDEO_SETTINGS.include?(key) && img !~ /\s#{key}="/
        img = img.sub(/<img\b/, %(<img #{key}="#{value}"))
      end
      img
    end

    def yes?(value)
      %w[yes true on 1].include?(value.to_s.strip.downcase)
    end

    def no?(value)
      %w[no false off 0].include?(value.to_s.strip.downcase)
    end

    # <img src="clip.mp4" ...> -> <video>. By default it plays silently on a
    # loop while on screen, like a GIF; autoplay="no" waits for a click, with
    # controls and sound. Speed, start and end are applied by the page script.
    def video(img)
      a = img.scan(/\s([a-zA-Z_:-]+)="([^"]*)"/).to_h
      auto = !no?(a["autoplay"])
      controls = a.key?("controls") ? yes?(a["controls"]) : !auto
      loop = a.key?("loop") ? yes?(a["loop"]) : auto
      muted = auto || (a.key?("muted") ? yes?(a["muted"]) : false)   # autoplay must be silent
      classes = [a["class"], ("manual" unless auto)].compact.join(" ").strip
      out = +%(<video src="#{a["src"]}" playsinline preload="metadata")
      out << %( aria-label="#{a["alt"]}") unless a["alt"].to_s.empty?
      out << %( class="#{classes}") unless classes.empty?
      %w[width height style poster data-group].each { |k| out << %( #{k}="#{a[k]}") if a[k] }
      out << " controls" if controls
      out << " muted" if muted
      out << " loop" if loop
      out << ' data-loop="no"' unless loop
      %w[speed start end].each { |k| out << %( data-#{k}="#{a[k].to_f}") if a[k] && a[k].to_f.positive? }
      out << "></video>"
    end

    # A table with a caption, a size ({: width="60%"} on the line under it), or
    # both becomes a figure; a sized table is centered in the column (and
    # full width on phones, where a narrower table would only be cramped).
    def table_figure(table, caption)
      width = table[/\A<table\b[^>]*?\swidth="([^"]+)"/, 1]
      return table if caption.nil? && width.nil?

      table = table.sub(/\A(<table\b[^>]*?)\swidth="[^"]+"/, '\\1')
      style = ""
      if width
        width = "#{width}px" if width.match?(/\A\d+(\.\d+)?\z/)
        style = %( style="width: #{width}; margin-left: auto; margin-right: auto")
      end
      cap = caption.to_s.strip.empty? ? "" : "<figcaption>#{caption.strip}</figcaption>"
      %(<figure class="table#{width ? " sized" : ""}"#{style}>#{table}#{cap}</figure>)
    end

    # Side by side (a row) or one at a time (slides).
    def group(items, classes, caption, width = nil)
      cap = caption.to_s.strip.empty? ? "" : "<figcaption>#{caption.strip}</figcaption>"
      # {: width="60%"} on the style line: the whole group at that width,
      # centered (phones show it full width).
      sized = ""
      if width
        width = "#{width}px" if width.match?(/\A\d+(\.\d+)?\z/)
        sized = %( style="width: #{width}; margin-left: auto; margin-right: auto")
      end
      slides = classes.include?("slides") || items.any? { |i| i.include?('data-group="slides"') }
      if slides
        imgs = items.map { |i| i.sub(/\sloading="[^"]*"/, "") }
        prev = '<svg width="16" height="16" viewBox="0 0 16 16" fill="none" aria-hidden="true"><path d="M10 3L5 8l5 5" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg>'
        nxt = '<svg width="16" height="16" viewBox="0 0 16 16" fill="none" aria-hidden="true"><path d="M6 3l5 5-5 5" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg>'
        %(<figure class="media-slides#{width ? " sized" : ""}"#{sized} tabindex="0" aria-roledescription="slides"><div class="slides-stage">#{imgs.join}</div>) +
          %(<div class="slides-bar"><button type="button" class="slides-prev" aria-label="Previous">#{prev}</button>) +
          %(<span class="slides-count" aria-live="polite">1 / #{imgs.size}</span>) +
          %(<button type="button" class="slides-next" aria-label="Next">#{nxt}</button></div>#{cap}</figure>)
      else
        extra = classes.include?("stack") ? " stack" : ""
        extra += " sized" if width
        %(<figure class="media-row#{extra}"#{sized}><div class="media-row-items" style="--n: #{items.size}">#{items.map { |i| lazy(i) }.join}</div>#{cap}</figure>)
      end
    end

    # ![Plots](plots.pdf#pages) -> one image per page (#pages=2-4: some pages),
    # marked to show as slides. The PDF plugin turns each page into a picture.
    def pdf_pages(img, src, range, doc)
      count = pdf_page_count(src, doc)
      pages = parse_range(range, count)
      pages = [1] if pages.empty?
      alt = img[/\salt="([^"]*)"/, 1].to_s
      pages.map do |n|
        page_img = img.sub(/\ssrc="[^"]*"/, %( src="#{src}#page=#{n}"))
        page_img = page_img.sub(/\salt="[^"]*"/, %( alt="#{alt}#{alt.empty? ? "" : ", "}page #{n}"))
        page_img.sub("<img ", '<img data-group="slides" ')
      end.join(" ")
    end

    def parse_range(range, count)
      return (1..count).to_a if range.nil? || range.strip.empty?

      range.split(",").flat_map do |part|
        a, b = part.strip.split("-").map(&:to_i)
        b ? (a..b).to_a : [a]
      end.select { |n| n >= 1 && n <= count }.uniq
    end

    def pdf_page_count(src, doc)
      return 1 unless doc
      site = doc.site
      url = doc.url.to_s
      dir = url.end_with?("/") ? url : File.dirname(url) + "/"
      path = src.start_with?("/") ? src : dir + src
      file = File.join(site.source, File.expand_path(path, "/"))
      out, _err, status = Open3.capture3("pdfinfo", file)
      return 1 unless status.success?
      (out[/^Pages:\s+(\d+)/, 1] || "1").to_i
    rescue Errno::ENOENT
      Jekyll.logger.warn "PDF pages:", "pdfinfo isn't installed (brew install poppler); showing page 1 only."
      1
    end

    def figure(media, caption)
      cap = caption.to_s.strip.empty? ? "" : "<figcaption>#{caption.strip}</figcaption>"
      "<figure>#{media}#{cap}</figure>"
    end

    # {: width="200"} becomes style="width: 200px" too, so the theme's own
    # image rule (75% wide) can't override the size you asked for.
    def sized(img)
      return img if img.include?(" style=")

      rules = img.scan(SIZE_ATTR).map do |prop, value|
        "#{prop}: #{value.match?(/\A\d+(\.\d+)?\z/) ? "#{value}px" : value}"
      end
      rules.empty? ? img : img.sub("<img ", %(<img style="#{rules.join('; ')}" ))
    end

    def lazy(img)
      img.include?("loading=") ? img : img.sub("<img ", '<img loading="lazy" ')
    end
  end
end

Jekyll::Hooks.register [:pages, :documents], :pre_render do |doc, payload|
  next unless PageAuthoring.markdown?(doc)

  text, found = PageAuthoring::Math.normalize(doc.content)
  doc.content = text
  next unless found

  doc.data["math"] = true
  payload["page"]["math"] = true # the layout's head checks this to load KaTeX
end

Jekyll::Hooks.register [:pages, :documents], :post_convert do |doc|
  doc.content = PageAuthoring::Figures.apply(doc.content, doc) if PageAuthoring.markdown?(doc)
end
