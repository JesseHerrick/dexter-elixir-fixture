defmodule Corpus.Catalog.Routing.Support.Operations.Internal.ItemMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Support.Operations.Internal.ItemMapper.Resource
  end
end

defmodule Corpus.Catalog.Routing.Support.Operations.Internal.ItemMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Support.Operations.Internal.ItemMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
