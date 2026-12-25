# Appendix: a collapsed row at the end of a project page, for deep readers
# (full model, code link, report). Skimmers never have to open it.
#
#   {% appendix Full model · Code · Report %}
#   ![Full Simulink model](model-full.png)
#   *Click to enlarge.*
#
#   - [Code on GitHub](https://github.com/...)
#   - [Report (PDF)](report.pdf)
#   {% endappendix %}
#
# The words after "appendix" are an optional gray hint on the right saying
# what's inside. Write the inside as normal Markdown: images, captions,
# math, and links all work. It looks and opens like a Coursework row. Open,
# its bottom line carries a small round arrow that closes it again.
#
# You shouldn't need to edit this file.

require "cgi"

module PageAuthoring
  class AppendixBlock < Liquid::Block
    CHEVRON = '<svg width="14" height="14" viewBox="0 0 16 16" fill="none" aria-hidden="true">' \
              '<path d="M4 6l4 4 4-4" stroke="currentColor" stroke-width="1.6" ' \
              'stroke-linecap="round" stroke-linejoin="round"/></svg>'

    def initialize(tag_name, markup, tokens)
      super
      @hint = markup.strip
    end

    def render(context)
      site = context.registers[:site]
      markdown = site.find_converter_instance(Jekyll::Converters::Markdown)
      body = markdown.convert(super.to_s.strip)
      hint = CGI.escapeHTML(@hint)

      # Starts and ends on its own line so the page's Markdown passes it
      # through untouched (it's already HTML).
      "\n\n<details class=\"course appendix\">" \
        "<summary class=\"course-row\">" \
        "<span class=\"course-name\">Appendix</span>" \
        "<span class=\"course-when\">#{hint}#{CHEVRON}</span>" \
        "</summary>\n" \
        "<div class=\"appendix-body\">\n#{body}\n</div>\n" \
        "<div class=\"appendix-end\"><button type=\"button\" class=\"appendix-close\" " \
        "aria-label=\"Close appendix\" title=\"Close appendix\">#{CHEVRON}</button></div>\n" \
        "</details>\n\n"
    end
  end
end

Liquid::Template.register_tag("appendix", PageAuthoring::AppendixBlock)
