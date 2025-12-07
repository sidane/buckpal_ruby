module Adapter
  module In
    module CLI
      class SendMoneyCommand
        def initialize(send_money_service:, account_repo:)
          @send_money_service = send_money_service
          @account_repo = account_repo
        end

        def call(source_account_id:, target_account_id:, amount:)
          command = Application::Port::In::SendMoneyData.new(
            source_account_id:,
            target_account_id:,
            amount:
          )
          send_money_service.new(account_repo:)
            .send_money(command)
        end

        private

        attr_reader :send_money_service, :account_repo
      end
    end
  end
end
