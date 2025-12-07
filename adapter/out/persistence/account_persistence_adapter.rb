require_relative "../../../application/domain/model/account"

module Adapter
  module Out
    module Persistence
      class AccountPersistenceAdapter
        def self.store
          @store ||= {
            1 => {
              id: 1,
              activities: [
                {
                  owner_account_id: 1,
                  source_account_id: nil,
                  target_account_id: 1,
                  amount: 1000,
                  timestamp: Time.new(2025, 12, 7)
                }
              ]
            },
            2 => {
              id: 2,
              activities: []
            }
          }
        end

        def self.find(account_id)
          account_data = store[account_id.to_i]
          Application::Domain::Model::Account.new(
            id: account_data[:id],
            activities: account_data[:activities].map do |data|
              Application::Domain::Model::Activity.new(**data)
            end
          )
        end

        def self.update_activities(account)
          store[account.id][:activities] = account.activities.map do |activity|
            {
              owner_account_id: activity.owner_account_id,
              source_account_id: activity.source_account_id,
              target_account_id: activity.target_account_id,
              amount: activity.amount,
              timestamp: activity.timestamp
            }
          end
        end
      end
    end
  end
end
