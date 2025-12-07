# frozen_string_literal: true

require "spec_helper"

describe Adapter::In::CLI::SendMoneyCommand do
  describe "#call" do
    it "sends money from one account to another" do
      source_account_id = 1
      target_account_id = 2
      amount = 50.0
      command = described_class.new(
        send_money_service: Application::Domain::Service::SendMoneyService,
        account_repo: InMemoryAccountRepo.new(
          accounts: {
            1 => Application::Domain::Model::Account.new(
              id: 1,
              activities: [
                Application::Domain::Model::Activity.new(
                  owner_account_id: 1,
                  source_account_id: nil,
                  target_account_id: 1,
                  amount: 100.0,
                  timestamp: Time.now - 3600
                )
              ]
            ),
            2 => Application::Domain::Model::Account.new(
              id: 2,
              activities: []
            )
          }
        )
      )

      result = command.call(
        source_account_id:,
        target_account_id:,
        amount:
      )

      expect(result).to eq(true)
    end
  end
end
