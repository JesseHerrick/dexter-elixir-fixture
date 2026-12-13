defmodule Corpus.Catalog.Catalog.Billing.StockPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Billing.StockPlanner.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Billing.StockPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Billing.StockPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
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
