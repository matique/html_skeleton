require_relative "lib/html_skeleton/version"

Gem::Specification.new do |s|
  s.name = "html_skeleton"
  s.version = Skeleton::VERSION
  s.platform = Gem::Platform::RUBY

  s.summary = "A simple helper for creating HTML calendars and tables"
  s.description = <<-DESCRIPTION
    A simple helper for creating HTML calendars and tables.

    An example in a view: <%= HtmlSkeleton.new.calendar %>

    The calendar/table may be embellished by user-supplied lambdas,
    e.g. for inserting link_to.
  DESCRIPTION

  s.author = "Dittmar Krall"
  s.email = "dittmar.krall@matiq.com"

  s.homepage = "https://github.com/matique/html_skeleton"
  s.license = "MIT"

  s.metadata["source_code_uri"] = "https://github.com/matique/html_skeleton"

  s.files = `git ls-files`.split("\n")
  s.require_paths = ["lib"]
  s.required_ruby_version = ">= 3.2"
end
