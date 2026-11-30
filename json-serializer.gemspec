# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = "json-serializer"
  s.version     = "2.0.0"
  s.summary     = "A Ruby JSON serializer in under 50 lines of code"
  s.description = s.summary
  s.author      = "Francesco Rodríguez"
  s.email       = "frodsan@me.com"
  s.homepage    = "https://github.com/frodsan/json-serializer"
  s.license     = "MIT"

  s.required_ruby_version = ">= 3.3"

  s.metadata = {
    "source_code_uri" => "https://github.com/frodsan/json-serializer",
    "changelog_uri" => "https://github.com/frodsan/json-serializer/blob/master/CHANGELOG.md",
    "bug_tracker_uri" => "https://github.com/frodsan/json-serializer/issues",
    "rubygems_mfa_required" => "true"
  }

  s.files = Dir["CHANGELOG.md", "LICENSE", "README.md", "lib/**/*.rb"]

  s.add_development_dependency "minitest"
  s.add_development_dependency "ostruct"
  s.add_development_dependency "rake"
end
