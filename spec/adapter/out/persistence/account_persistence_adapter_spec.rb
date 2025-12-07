require "spec_helper"
require "adapter/out/persistence/account_persistence_adapter"

RSpec.describe Adapter::Out::Persistence::AccountPersistenceAdapter do
  describe ".find" do
    it "retrieves an account by its ID" do
      account = described_class.find(1)

      expect(account.id).to eq(1)
      expect(account.activities.length).to eq(1)
      expect(account.activities.first.amount).to eq(1000)
    end
  end

  describe ".update_activities" do
    it "updates the activities of an account" do
      account = described_class.find(2)
      new_activity = Application::Domain::Model::Activity.new(
        owner_account_id: 2,
        source_account_id: nil,
        target_account_id: 2,
        amount: 500,
        timestamp: Time.new(2025, 12, 8)
      )
      account.activities << new_activity

      described_class.update_activities(account)

      updated_account = described_class.find(2)
      expect(updated_account.activities.length).to eq(1)
      expect(updated_account.activities.first.amount).to eq(500)
    end
  end
end
