module Application
  module Port
    module In
      SendMoneyCommand = Data.define(:source_account_id, :target_account_id, :amount) do
        def initialize(source_account_id:, target_account_id:, amount:)
          super
          validate_source_account_id_is_present!
          validate_target_account_id_is_present!
          validate_amount_is_positive!
        end

        private

        def validate_source_account_id_is_present!
          if source_account_id.nil?
            raise ArgumentError, "Source account ID must be provided"
          end
        end

        def validate_target_account_id_is_present!
          if target_account_id.nil?
            raise ArgumentError, "Target account ID must be provided"
          end
        end

        def validate_amount_is_positive!
          if amount.nil? || amount <= 0
            raise ArgumentError, "Amount must be positive"
          end
        end
      end
    end
  end
end
