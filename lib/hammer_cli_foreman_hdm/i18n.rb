# frozen_string_literal: true

require 'hammer_cli/i18n'
module HammerCLIForemanHdm
  module I18n
    class LocaleDomain < HammerCLI::I18n::LocaleDomain
      def translated_files
        Dir.glob(File.join(File.dirname(__FILE__), '../**/*.rb'))
      end

      def locale_dir
        File.join(File.dirname(__FILE__), '../../locale')
      end

      def domain_name
        'hammer_cli_foreman_hdm'
      end

      def type
        :mo
      end
    end
  end
end

HammerCLI::I18n.add_domain(HammerCLIForemanHdm::I18n::LocaleDomain.new)
