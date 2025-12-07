# frozen_string_literal: true

require "spec_helper"

require "application/domain/service/send_money_service"
require "application/domain/model/account"
require "application/domain/model/activity"
require "application/port/in/send_money_data"

RSpec.describe Application::Domain::Service::SendMoneyService do
  describe "#send_money" do
    it "moves funds between accounts" do
      account_repo = InMemoryAccountRepo.with_accounts
      source_account = account_repo.find(1)
      target_account = account_repo.find(2)
      command = Application::Port::In::SendMoneyData.new(
        source_account_id: 1,
        target_account_id: 2,
        amount: 250
      )
      service = described_class.new(account_repo:)

      result = service.send_money(command)

      expect(result).to eq(true)
      expect(source_account.balance).to eq(750)
      expect(target_account.balance).to eq(250)
    end
  end
end
