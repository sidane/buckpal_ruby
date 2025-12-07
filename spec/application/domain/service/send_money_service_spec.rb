# frozen_string_literal: true

require "spec_helper"

require "application/domain/service/send_money_service"
require "application/domain/model/account"
require "application/domain/model/activity"
require "application/port/in/send_money_data"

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

RSpec.describe Application::Domain::Service::SendMoneyService do
  describe "#send_money" do
    it "moves funds between accounts" do
      source_account = Application::Domain::Model::Account.new(
        id: 1,
        activities: [
          Application::Domain::Model::Activity.new(
            owner_account_id: 1,
            source_account_id: nil,
            target_account_id: 1,
            amount: 1_000,
            timestamp: Time.now
          )
        ]
      )
      target_account = Application::Domain::Model::Account.new(
        id: 2,
        activities: []
      )
      account_repo = InMemoryAccountRepo.new(
        accounts: {
          1 => source_account,
          2 => target_account
        }
      )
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
