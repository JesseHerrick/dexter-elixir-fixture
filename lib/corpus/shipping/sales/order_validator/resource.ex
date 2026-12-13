defmodule Corpus.Shipping.Sales.OrderValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Sales.OrderValidator.Resource
  end
end

defmodule Corpus.Shipping.Sales.OrderValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Sales.OrderValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
