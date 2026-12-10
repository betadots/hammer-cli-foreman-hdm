module HammerCLIForemanHdm
  module CommandExtensions
    class HostInfo < HammerCLI::CommandExtensions
      output do |definition|
        definition.insert(:after, :location, HammerCLIForemanHdm::Host::InfoCommand.output_definition.fields)
      end
    end

    class HostList < HammerCLI::CommandExtensions
      output do |definition|
        definition.insert(:after, :operatingsystem, HammerCLIForemanHdm::Host::ListCommand.output_definition.fields)
      end
    end

    class HostHdmProxy < HammerCLI::CommandExtensions
      option_family associate: 'hdm_proxy' do
        child '--hdm-proxy', 'HDM_PROXY_NAME', _('Name of HDM proxy')
      end

      request_params do |params, command_object|
        if command_object.option_hdm_proxy
          params['host']['hdm_proxy_id'] ||= HammerCLIForemanHdm::CommandExtensions::HostHdmProxy.proxy_id(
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
