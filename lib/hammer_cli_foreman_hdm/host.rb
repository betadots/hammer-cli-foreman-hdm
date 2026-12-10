require 'hammer_cli_foreman/host'
require 'hammer_cli_foreman_hdm/host'
require 'hammer_cli_foreman_hdm/command_extensions/host'

module HammerCLIForemanHdm
  class Host < HammerCLIForemanHdm::Command
    class ListCommand < HammerCLIForemanHdm::InfoCommand
      output do
        field nil, _("HDM Proxy"), Fields::SingleReference, :key => :hdm_proxy
      end
    end

    class InfoCommand < HammerCLIForemanHdm::InfoCommand
      output do
        field nil, _("HDM Proxy"), Fields::SingleReference, :key => :hdm_proxy
      end
    end
  end

  HammerCLIForeman::Host::CreateCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostHdmProxy.new
  )

  HammerCLIForeman::Host::UpdateCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostHdmProxy.new
  )

  HammerCLIForeman::Host::InfoCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostInfo.new
  )

  HammerCLIForeman::Host::ListCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostList.new
  )
end
