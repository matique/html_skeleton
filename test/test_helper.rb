if ENV["COVERAGE"]
  require "simplecov"

  SimpleCov.start do
    skip "/test/"
  end
end

require "minitest/autorun"

require "html_skeleton"
require "date"

def assert_tag_count(html, tag, count)
  matches = html.scan(/<#{tag}(?=[[:space:]>])/)
  assert_equal count, matches.length
end

def assert_css_class(html, tag, css_class)
  assert_match(
    %r{<#{Regexp.escape(tag)}\b[^>]*class="#{Regexp.escape(css_class)}"},
    html
  )
end
