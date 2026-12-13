defmodule Corpus.Routing.Returns.StockHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Returns.StockHandler.Resource
  end
end

defmodule Corpus.Routing.Returns.StockHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Returns.StockHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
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
