defmodule Corpus.Payments.Finance.Analytics.Archive.ShipmentMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Finance.Analytics.Archive.ShipmentMapper.Resource
  end
end

defmodule Corpus.Payments.Finance.Analytics.Archive.ShipmentMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Finance.Analytics.Archive.ShipmentMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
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
