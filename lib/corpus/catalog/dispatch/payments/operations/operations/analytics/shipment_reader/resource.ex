defmodule Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Resource do
  use Ash.Resource,
    domain:
      Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
