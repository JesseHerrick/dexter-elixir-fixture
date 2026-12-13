defmodule Corpus.Shipping.Routing.RecordValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Routing.RecordValidator.Resource
  end
end

defmodule Corpus.Shipping.Routing.RecordValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Routing.RecordValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
