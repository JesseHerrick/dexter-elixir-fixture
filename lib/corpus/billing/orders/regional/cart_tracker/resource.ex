defmodule Corpus.Billing.Orders.Regional.CartTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Orders.Regional.CartTracker.Resource
  end
end

defmodule Corpus.Billing.Orders.Regional.CartTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Orders.Regional.CartTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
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
