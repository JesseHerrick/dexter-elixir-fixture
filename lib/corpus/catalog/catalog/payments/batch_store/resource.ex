defmodule Corpus.Catalog.Catalog.Payments.BatchStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Payments.BatchStore.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Payments.BatchStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Payments.BatchStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:batch_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
