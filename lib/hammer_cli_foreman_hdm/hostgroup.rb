require 'hammer_cli_foreman/hostgroup'
require 'hammer_cli_foreman_hdm/command_extensions/hostgroup'

module HammerCLIForemanHdm
  class Hostgroup < HammerCLIForemanHdm::Command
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

  HammerCLIForeman::Hostgroup::CreateCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostgroupHdmProxy.new
  )

  HammerCLIForeman::Hostgroup::UpdateCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostgroupHdmProxy.new
  )

  HammerCLIForeman::Hostgroup::InfoCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostgroupInfo.new
  )

  HammerCLIForeman::Hostgroup::ListCommand.extend_with(
    HammerCLIForemanHdm::CommandExtensions::HostgroupList.new
  )
end
