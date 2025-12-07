require_relative "../../../application/port/in/send_money_data"
require_relative "../../../application/domain/service/send_money_service"
require_relative "../../../adapter/out/persistence/account_persistence_adapter"
# require "../../../adapter/out/persistence/"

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
            account_repo: Adapter::Out::Persistence::AccountPersistenceAdapter
          ).send_money(command)
        end
      end
    end
  end
end

SendMoneyCommand = Adapter::In::CLI::SendMoneyCommand
