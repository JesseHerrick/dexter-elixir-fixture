defmodule Corpus.Catalog.Dispatch.Routing.Shared.OrderFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Routing.Shared.OrderFormatter.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Routing.Shared.OrderFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Routing.Shared.OrderFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
