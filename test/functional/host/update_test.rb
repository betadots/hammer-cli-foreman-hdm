require_relative '../../test_helper'

module HammerCLIForemanHdm
  describe Host do
    describe UpdateCommand do
      it 'allows hdm proxy id' do
        api_expects(:hosts, :update).with_params({
          :id => '1',
          :host => { :hdm_proxy_id => 1 },
        })
        run_cmd(%w[host update --id 1 --hdm-proxy-id 1])
      end

      it 'allows hdm proxy name' do
        api_expects(:smart_proxies, :index) do |p|
          p[:search] = "name = \"sp1\""
        end.returns(index_response([{ 'id' => 1 }]))
        api_expects(:hosts, :update) do |p|
          p['host']['hdm_proxy_id'] == 1 &&
            p['id'] == '1'
        end
        run_cmd(%w[host update --id 1 --hdm-proxy sp1])
      end
    end
  end
end
