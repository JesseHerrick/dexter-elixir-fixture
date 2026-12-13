defmodule Corpus.Catalog.Catalog.Returns.Operations.CartDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Returns.Operations.CartDecoder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Returns.Operations.CartDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Returns.Operations.CartDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:cart_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
