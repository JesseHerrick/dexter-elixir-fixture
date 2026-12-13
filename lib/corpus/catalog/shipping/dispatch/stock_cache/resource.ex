defmodule Corpus.Catalog.Shipping.Dispatch.StockCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Dispatch.StockCache.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Dispatch.StockCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Dispatch.StockCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
