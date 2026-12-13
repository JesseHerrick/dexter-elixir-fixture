defmodule Corpus.Catalog.Shipping.Ledger.Internal.StockChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Ledger.Internal.StockChecker.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Ledger.Internal.StockChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Ledger.Internal.StockChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:stock_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
