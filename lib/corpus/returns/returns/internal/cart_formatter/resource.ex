defmodule Corpus.Returns.Returns.Internal.CartFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Returns.Internal.CartFormatter.Resource
  end
end

defmodule Corpus.Returns.Returns.Internal.CartFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Returns.Internal.CartFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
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
