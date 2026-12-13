defmodule Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Resource
  end
end

defmodule Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
