defmodule Corpus.Catalog.Ledger.Catalog.Analytics.ShipmentRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Ledger.Catalog.Analytics.ShipmentRegistry.Resource
  end
end

defmodule Corpus.Catalog.Ledger.Catalog.Analytics.ShipmentRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Ledger.Catalog.Analytics.ShipmentRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
