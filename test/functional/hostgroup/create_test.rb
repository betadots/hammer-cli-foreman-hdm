require_relative '../../test_helper'

module HammerCLIForemanHdm
  describe Hostgroup do
    describe CreateCommand do
      it 'allows hdm proxy id' do
        api_expects(:hostgroups, :create).with_params({
          :hostgroup => {
            :name => 'hg1',
            :hdm_proxy_id => 1,
          },
        })
        run_cmd(%w[hostgroup create --name hg1 --hdm-proxy-id 1])
      end

      it 'allows hdm proxy name' do
        api_expects(:smart_proxies, :index) do |p|
          p[:search] = "name = \"sp1\""
        end.returns(index_response([{ 'id' => 1 }]))
        api_expects(:hostgroups, :create) do |p|
          p['hostgroup']['hdm_proxy_id'] == 1 &&
            p['hostgroup']['name'] == 'hg1'
        end
        run_cmd(%w[hostgroup create --name hg1 --hdm-proxy sp1])
      end
    end
  end
end
