# frozen_string_literal: true

require "spec_helper"

describe Adapter::In::CLI::SendMoneyCommand do
  describe "#call" do
    it "sends money from one account to another" do
      command = described_class.new(
        send_money_service: Application::Domain::Service::SendMoneyService,
        account_repo: InMemoryAccountRepo.with_accounts
      )

      result = command.call(
        source_account_id: 1,
        target_account_id: 2,
        amount: 50.0
      )

      expect(result).to eq(true)
    end
  end
end
