defmodule Corpus.Orders.Sales.Analytics.CartFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Sales.Analytics.CartFormatter.Resource
  end
end

defmodule Corpus.Orders.Sales.Analytics.CartFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Sales.Analytics.CartFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
