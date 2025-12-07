require_relative "activity"
require "byebug"

module Application
  module Domain
    module Model
      class Account
        class InsufficientFundsError < StandardError; end

        attr_reader :id, :activities, :clock

        def initialize(id:, activities:, clock: -> { Time.now })
          @id = id
          @activities = activities
          @clock = clock
        end

        def balance
          activities.reduce(0) do |sum, activity|
            if activity.target_account_id == id
              sum + activity.amount
            elsif activity.source_account_id == id
              sum - activity.amount
            else
              sum
            end
          end
        end

        def deposit(amount:, source_account_id:)
          deposit = Activity.new(
            owner_account_id: id,
            source_account_id: source_account_id,
            target_account_id: id,
            amount: amount,
            timestamp: clock.call
          )

          add_activity(deposit)
          true
        end

        def withdraw(amount:, target_account_id:)
          unless can_withdraw?(amount)
            raise(
              InsufficientFundsError,
              <<-ERROR
                Insufficient funds for withdrawal.
                Available balance: #{balance},
                Requested amount: #{amount}"
              ERROR
            )
          end

          withdrawal = Activity.new(
            owner_account_id: id,
            source_account_id: id,
            target_account_id: target_account_id,
            amount: amount,
            timestamp: clock.call
          )

          add_activity(withdrawal)
          true
        end

        private

        def add_activity(activity)
          activities << activity
        end

        def can_withdraw?(amount)
          balance >= amount
        end
      end
    end
  end
end
