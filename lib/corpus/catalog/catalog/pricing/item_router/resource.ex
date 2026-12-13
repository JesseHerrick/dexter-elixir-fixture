defmodule Corpus.Catalog.Catalog.Pricing.ItemRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Pricing.ItemRouter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Pricing.ItemRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Pricing.ItemRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
