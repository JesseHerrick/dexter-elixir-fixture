defmodule Corpus.Billing.Orders.Archive.OrderChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Orders.Archive.OrderChecker.Resource
  end
end

defmodule Corpus.Billing.Orders.Archive.OrderChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Orders.Archive.OrderChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
