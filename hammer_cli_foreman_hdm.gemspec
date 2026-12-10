lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'hammer_cli_foreman_hdm/version'

Gem::Specification.new do |spec|
  spec.name          = 'hammer_cli_foreman_hdm'
  spec.version       = HammerCLIForemanHdm.version.dup
  spec.authors       = ['betadots GmbH']
  spec.email         = ['info@betadots.de']
  spec.homepage      = 'https://github.com/betadots/hammer-cli-foreman-hdm'
  spec.license       = 'GPL-3.0-only'

  spec.platform      = Gem::Platform::RUBY
  spec.summary       = 'Foreman HDM plugin for Hammer CLI'

  # TODO: Don't forget to update required files accordingly!
  spec.files         = Dir['{lib,config}/**/*', 'LICENSE', 'README*'] + Dir["locale/**/*.{po,pot,mo}"]
  spec.require_paths = ['lib']

  spec.add_dependency 'hammer_cli_foreman', '> 2.6.0', '< 6.0.0'

  spec.required_ruby_version = '>= 2.7', '< 4'
end
