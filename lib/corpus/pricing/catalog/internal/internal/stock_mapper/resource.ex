defmodule Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Resource
  end
end

defmodule Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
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
