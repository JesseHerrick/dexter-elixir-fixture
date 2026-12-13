defmodule Corpus.Orders.Reports.Analytics.Operations.Archive.ShipmentRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Reports.Analytics.Operations.Archive.ShipmentRegistry.Resource
  end
end

defmodule Corpus.Orders.Reports.Analytics.Operations.Archive.ShipmentRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Reports.Analytics.Operations.Archive.ShipmentRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:shipment_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_shipment_key, action: :read, get_by: [:shipment_key]
    define :create_record, action: :create, args: [:shipment_key]
  end
end
