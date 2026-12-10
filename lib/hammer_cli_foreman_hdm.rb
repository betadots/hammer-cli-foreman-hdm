module HammerCLIForemanHdm
  require 'hammer_cli'
  require 'hammer_cli/logger'
  require 'hammer_cli_foreman'

  require 'hammer_cli_foreman_hdm/version'
  require 'hammer_cli_foreman_hdm/commands'

  # extensions to hammer_cli_foreman commands
  require 'hammer_cli_foreman_hdm/host'
  require 'hammer_cli_foreman_hdm/hostgroup'
end
