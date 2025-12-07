# frozen_string_literal: true

require "spec_helper"
require "adapter/in/cli/send_money_command"

describe Adapter::In::CLI::SendMoneyCommand do
  describe ".call" do
    it "sends money from one account to another" do
      source_account_id = 1
      target_account_id = 2
      amount = 50.0

      result = described_class.call(
        source_account_id:,
        target_account_id:,
        amount:
      )

      expect(result).to eq(true)
    end
  end
end
