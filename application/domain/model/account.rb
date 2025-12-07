module Application
  module Domain
    module Model
      class Account
        def initialize(id:, baseline_balance:, activity_window:, clock: -> { Time.now })
          @id = id
          @baseline_balance = baseline_balance
          @activity_window = activity_window
        end

        def calculate_balance
          baseline_balance + activity_window.calculate_net_balance(id)
        end

        def deposit(amount:, source_account_id:)
          deposit = Activity.new(
            owner_account_id: id,
            source_account_id: source_account_id,
            target_account_id: id,
            amount: amount,
            timestamp: clock.call
          )

          activity_window.add_activity(deposit)
          true
        end

        def withdraw(amount:, target_account_id:)
          unless can_withdraw?(amount)
            return false
          end

          withdrawal = Activity.new(
            owner_account_id: id,
            source_account_id: id,
            target_account_id: target_account_id,
            amount: amount,
            timestamp: clock.call
          )

          activity_window.add_activity(withdrawal)
          true
        end

        private

        attr_reader :id, :baseline_balance, :activity_window

        def can_withdraw?(amount)
          calculate_balance >= amount
        end
      end
    end
  end
end
