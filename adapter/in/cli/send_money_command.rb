require_relative "../../../application/port/in/send_money_data"
require_relative "../../../application/domain/service/send_money_service"
# require "../../../adapter/out/persistence/load_account_port"
# require "../../../adapter/out/persistence/update_account_state_port"

module Adapter
  module In
    module CLI
      class SendMoneyCommand
        def self.call(source_account_id:, target_account_id:, amount:)
          command = Application::Port::In::SendMoneyData.new(
            source_account_id:,
            target_account_id:,
            amount:
          )
          Application::Domain::Service::SendMoneyService.new(
            load_account_port: nil,
            update_account_state_port: nil
          ).send_money(command)
        end
      end
    end
  end
end

SendMoneyCommand = Adapter::In::CLI::SendMoneyCommand
