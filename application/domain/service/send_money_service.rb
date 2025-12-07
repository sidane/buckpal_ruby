module Application
  module Domain
    module Service
      class SendMoneyService
        def initialize(account_repo:)
          @account_repo = account_repo
        end

        def send_money(data)
          source_account = account_repo.find(data.source_account_id)
          target_account = account_repo.find(data.target_account_id)

          source_account.withdraw(
            amount: data.amount,
            target_account_id: data.target_account_id
          )
          target_account.deposit(
            amount: data.amount,
            source_account_id: data.source_account_id
          )

          account_repo.update_activities(source_account)
          account_repo.update_activities(target_account)

          true
        end

        private

        attr_reader :account_repo
      end
    end
  end
end
