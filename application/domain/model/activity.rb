module Application
  module Domain
    module Model
      Activity = Data.define(:owner_account_id, :source_account_id, :target_account_id, :amount, :timestamp)
    end
  end
end
