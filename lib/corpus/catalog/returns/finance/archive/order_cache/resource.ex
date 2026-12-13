defmodule Corpus.Catalog.Returns.Finance.Archive.OrderCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Finance.Archive.OrderCache.Resource
  end
end

defmodule Corpus.Catalog.Returns.Finance.Archive.OrderCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Finance.Archive.OrderCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
