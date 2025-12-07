class InMemoryAccountRepo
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
