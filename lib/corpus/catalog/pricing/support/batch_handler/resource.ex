defmodule Corpus.Catalog.Pricing.Support.BatchHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Support.BatchHandler.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Support.BatchHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Support.BatchHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
