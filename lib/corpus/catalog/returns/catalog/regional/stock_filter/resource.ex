defmodule Corpus.Catalog.Returns.Catalog.Regional.StockFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Catalog.Regional.StockFilter.Resource
  end
end

defmodule Corpus.Catalog.Returns.Catalog.Regional.StockFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Catalog.Regional.StockFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:stock_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
