defmodule Corpus.Sales.Ledger.CartMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Ledger.CartMapper.Resource
  end
end

defmodule Corpus.Sales.Ledger.CartMapper.Resource do
  use Ash.Resource, domain: Corpus.Sales.Ledger.CartMapper.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:cart_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
