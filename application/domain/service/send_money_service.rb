module Application
  module Domain
    module Service
      class SendMoneyService
        def initialize(load_account_port:, update_account_state_port:)
          @load_account_port = load_account_port
          @update_account_state_port = update_account_state_port
        end

        def send_money(command)
          true
        end

        private

        attr_reader :load_account_port, :update_account_state_port
      end
    end
  end
end
