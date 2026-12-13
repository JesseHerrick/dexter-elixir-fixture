defmodule Corpus.Ledger.Sales.CartRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Ledger.Sales.CartRegistry.Resource
  end
end

defmodule Corpus.Ledger.Sales.CartRegistry.Resource do
  use Ash.Resource, domain: Corpus.Ledger.Sales.CartRegistry.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
