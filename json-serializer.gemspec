# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = "json-serializer"
  s.version     = "1.0.0"
  s.summary     = "Customize JSON output through serializer objects"
  s.description = s.summary
  s.author      = "Francesco Rodríguez"
  s.email       = "frodsan@me.com"
  s.homepage    = "https://github.com/frodsan/json-serializer"
  s.license     = "MIT"

  s.metadata = {
    "source_code_uri" => "https://github.com/frodsan/json-serializer",
    "bug_tracker_uri" => "https://github.com/frodsan/json-serializer/issues",
    "rubygems_mfa_required" => "true"
  }

  s.files = Dir["LICENSE", "README.md", "lib/**/*.rb"]

  s.add_development_dependency "minitest"
  s.add_development_dependency "minitest-sugar"
  s.add_development_dependency "ostruct"
  s.add_development_dependency "rake"
end
