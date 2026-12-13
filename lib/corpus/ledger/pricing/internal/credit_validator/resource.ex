defmodule Corpus.Ledger.Pricing.Internal.CreditValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Pricing.Internal.CreditValidator.Resource
  end
end

defmodule Corpus.Ledger.Pricing.Internal.CreditValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Pricing.Internal.CreditValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
