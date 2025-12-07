require "spec_helper"
require "application/domain/model/account"

RSpec.describe Application::Domain::Model::Account do
  describe "#balance" do
    it "calculates the correct balance based on activities" do
      activities = [
        Application::Domain::Model::Activity.new(
          owner_account_id: 1,
          source_account_id: 2,
          target_account_id: 1,
          amount: 100,
          timestamp: Time.now
        ),
        Application::Domain::Model::Activity.new(
          owner_account_id: 1,
          source_account_id: 1,
          target_account_id: 3,
          amount: 50,
          timestamp: Time.now
        )
      ]

      account = described_class.new(id: 1, activities: activities)

      expect(account.balance).to eq(50)
    end
  end

  describe "#deposit" do
    it "adds a deposit activity and updates the balance" do
      account = described_class.new(id: 1, activities: [])

      account.deposit(amount: 200, source_account_id: 2)

      expect(account.balance).to eq(200)
    end
  end

  describe "#withdraw" do
    context "when sufficient funds are available" do
      it "adds a withdrawal activity and updates the balance" do
        activities = [
          Application::Domain::Model::Activity.new(
            owner_account_id: 1,
            source_account_id: 2,
            target_account_id: 1,
            amount: 300,
            timestamp: Time.now
          )
        ]

        account = described_class.new(id: 1, activities: activities)

        account.withdraw(amount: 100, target_account_id: 3)

        expect(account.balance).to eq(200)
      end
    end

    context "when insufficient funds are available" do
      it "raises an InsufficientFundsError" do
        activities = [
          Application::Domain::Model::Activity.new(
            owner_account_id: 1,
            source_account_id: 2,
            target_account_id: 1,
            amount: 50,
            timestamp: Time.now
          )
        ]

        account = described_class.new(id: 1, activities: activities)

        expect {
          account.withdraw(amount: 100, target_account_id: 3)
        }.to raise_error(Application::Domain::Model::Account::InsufficientFundsError)
      end
    end
  end
end
