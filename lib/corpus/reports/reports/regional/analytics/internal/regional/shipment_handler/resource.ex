defmodule Corpus.Reports.Reports.Regional.Analytics.Internal.Regional.ShipmentHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Reports.Regional.Analytics.Internal.Regional.ShipmentHandler.Resource
  end
end

defmodule Corpus.Reports.Reports.Regional.Analytics.Internal.Regional.ShipmentHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Reports.Regional.Analytics.Internal.Regional.ShipmentHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :shipment_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
