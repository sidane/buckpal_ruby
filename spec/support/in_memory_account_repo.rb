class InMemoryAccountRepo
  def self.with_accounts
    new(accounts: {
      1 => Application::Domain::Model::Account.new(
        id: 1,
        activities: [
          Application::Domain::Model::Activity.new(
            owner_account_id: 1,
            source_account_id: nil,
            target_account_id: 1,
            amount: 1000,
            timestamp: Time.now
          )
        ]
      ),
      2 => Application::Domain::Model::Account.new(
        id: 2,
        activities: []
      )
    })
  end

  def initialize(accounts:)
    @accounts = accounts
  end

  def find(account_id)
    accounts.fetch(account_id)
  end

  def update_activities(account)
    accounts[account.id] = account
  end

  private

  attr_reader :accounts
end
