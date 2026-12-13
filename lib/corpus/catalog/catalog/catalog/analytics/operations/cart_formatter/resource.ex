defmodule Corpus.Catalog.Catalog.Catalog.Analytics.Operations.CartFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Catalog.Analytics.Operations.CartFormatter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Catalog.Analytics.Operations.CartFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Catalog.Analytics.Operations.CartFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
