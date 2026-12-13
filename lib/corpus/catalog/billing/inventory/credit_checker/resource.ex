defmodule Corpus.Catalog.Billing.Inventory.CreditChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Inventory.CreditChecker.Resource
  end
end

defmodule Corpus.Catalog.Billing.Inventory.CreditChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Inventory.CreditChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:credit_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
