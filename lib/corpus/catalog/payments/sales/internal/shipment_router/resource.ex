defmodule Corpus.Catalog.Payments.Sales.Internal.ShipmentRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Sales.Internal.ShipmentRouter.Resource
  end
end

defmodule Corpus.Catalog.Payments.Sales.Internal.ShipmentRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Sales.Internal.ShipmentRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
