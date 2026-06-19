$:.push File.expand_path("../lib", __FILE__)
require 'scriptoria_core/client/version'

Gem::Specification.new do |s|
  s.name              = 'scriptoria-core-client'
  s.version           = ScriptoriaCore::Client::VERSION
  s.summary           = "A Ruby client for the Scriptoria Core web service."
  s.description       = "A Ruby client for IFAD Scriptoria Core Application's REST API."
  s.license           = "MIT"

  s.author            = ["Luca Spiller", "Antonio Delfin"]
  s.email             = ["l.spiller@ifad.org", "a.delfin@ifad.org"]
  s.homepage          = "https://github.com/ifad/scriptoria-core-client"

  s.files             = `git ls-files`.split("\n")
  s.require_paths     = ["lib"]

  # Consumers span Ruby 2.4 (garts, Rails 4.2) up to 4.0.5 (edoc/noobs upgrades).
  # The gem is Rails-agnostic (typhoeus only), so Ruby is the meaningful axis.
  s.required_ruby_version = '>= 2.4'

  # ~> 1.0 lets the bundler resolver pick the newest typhoeus line each Ruby
  # supports (1.3 + ffi 1.12 on 2.4; 1.4 + ffi 1.15/1.17 on newer).
  s.add_dependency('typhoeus', '~> 1.0')

  s.add_development_dependency 'webmock'
  s.add_development_dependency 'rspec', '>= 3.4.0'

  s.test_files = s.files.grep %r[^(test|spec|features)]
end
