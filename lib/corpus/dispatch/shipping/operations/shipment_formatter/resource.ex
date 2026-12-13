defmodule Corpus.Dispatch.Shipping.Operations.ShipmentFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Shipping.Operations.ShipmentFormatter.Resource
  end
end

defmodule Corpus.Dispatch.Shipping.Operations.ShipmentFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Shipping.Operations.ShipmentFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:shipment_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_shipment_key, action: :read, get_by: [:shipment_key]
    define :create_record, action: :create, args: [:shipment_key]
  end
end
