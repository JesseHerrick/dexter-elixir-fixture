defmodule Corpus.Catalog.Payments.Returns.Operations.StockWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Returns.Operations.StockWriter.Resource
  end
end

defmodule Corpus.Catalog.Payments.Returns.Operations.StockWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Returns.Operations.StockWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
