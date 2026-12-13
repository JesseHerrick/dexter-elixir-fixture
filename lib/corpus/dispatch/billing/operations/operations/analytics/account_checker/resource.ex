defmodule Corpus.Dispatch.Billing.Operations.Operations.Analytics.AccountChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Billing.Operations.Operations.Analytics.AccountChecker.Resource
  end
end

defmodule Corpus.Dispatch.Billing.Operations.Operations.Analytics.AccountChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Billing.Operations.Operations.Analytics.AccountChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:account_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
