require_relative '../../test_helper'

module HammerCLIForemanHdm
  describe Host do
    describe CreateCommand do
      let(:cmd) { %w[host create] }
      let(:minimal_params_without_hostgroup) { %w[--location-id=1 --organization-id=1 --name=hst1] }

      it 'allows hdm proxy id' do
        params = %w[--hdm-proxy-id=1]
        api_expects(:hosts, :create).with_params(
          {
            host: {
              name: 'hst1',
              hdm_proxy_id: 1,
            },
          }
        )
        run_cmd(cmd + minimal_params_without_hostgroup + params)
      end

      it 'allows hdm proxy name' do
        params = %w[--hdm-proxy=sp1]
        api_expects(:smart_proxies, :index) do |p|
          p[:search] = 'name = "sp1"'
        end.returns(index_response([{ 'id' => 1 }]))
        api_expects(:hosts, :create) do |p|
          p['host']['hdm_proxy_id'] == 1 &&
            p['host']['name'] == 'hst1'
        end
        run_cmd(cmd + minimal_params_without_hostgroup + params)
      end
    end
  end
end
