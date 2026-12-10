module HammerCLIForemanHdm
  module CommandExtensions
    class HostgroupInfo < HammerCLI::CommandExtensions
      output do |definition|
        definition.insert(:after, :compute_resource, HammerCLIForemanHdm::Hostgroup::InfoCommand.output_definition.fields)
      end
    end

    class HostgroupList < HammerCLI::CommandExtensions
      output do |definition|
        definition.insert(:after, :operatingsystem, HammerCLIForemanHdm::Hostgroup::ListCommand.output_definition.fields)
      end
    end

    class HostgroupHdmProxy < HammerCLI::CommandExtensions
      option '--hdm-proxy', 'HDM_PROXY_NAME', _('Name of HDM proxy')

      request_params do |params, command_object|
        if command_object.option_hdm_proxy
          params['hostgroup']['hdm_proxy_id'] ||= HammerCLIForemanHdm::CommandExtensions::HostgroupHdmProxy.proxy_id(
            command_object.resolver, command_object.option_hdm_proxy
          )
        end
      end

      def self.proxy_id(resolver, name)
        resolver.smart_proxy_id('option_name' => name)
      end
    end
  end
end
