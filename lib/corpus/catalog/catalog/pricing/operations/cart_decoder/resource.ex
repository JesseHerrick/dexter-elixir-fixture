defmodule Corpus.Catalog.Catalog.Pricing.Operations.CartDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Pricing.Operations.CartDecoder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Pricing.Operations.CartDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Pricing.Operations.CartDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
