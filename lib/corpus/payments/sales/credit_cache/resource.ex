defmodule Corpus.Payments.Sales.CreditCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Sales.CreditCache.Resource
  end
end

defmodule Corpus.Payments.Sales.CreditCache.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Sales.CreditCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
