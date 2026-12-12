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
#
# You shouldn't need to edit this file.

require "strscan"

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
          prose << line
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
    IMAGE_PARA = %r{<p>\s*(#{IMG})\s*(?:(?:<br\s*/?>)?\s*#{CAPTION}\s*)?</p>}m
    # Directly under the video (one line break); after a blank line it's a normal paragraph.
    VIDEO_CAPTION = %r{^(<video\b[^>]*>(?:(?!</video>).)*</video>)[ \t]*\n<p>\s*#{CAPTION}\s*</p>}m

    module_function

    SIZE_ATTR = /\s(width|height)="([^"]+)"/

    def apply(html)
      html = html.gsub(/<img\b[^>]*>/) { |img| sized(img) }
      html = html.gsub(IMAGE_PARA) { figure(lazy(Regexp.last_match(1)), Regexp.last_match(2)) }
      html.gsub(VIDEO_CAPTION) { figure(Regexp.last_match(1), Regexp.last_match(2)) }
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
  doc.content = PageAuthoring::Figures.apply(doc.content) if PageAuthoring.markdown?(doc)
end
