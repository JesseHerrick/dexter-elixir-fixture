defmodule Corpus.Ledger.Sales.CreditBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Sales.CreditBuilder.Resource
  end
end

defmodule Corpus.Ledger.Sales.CreditBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Sales.CreditBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
