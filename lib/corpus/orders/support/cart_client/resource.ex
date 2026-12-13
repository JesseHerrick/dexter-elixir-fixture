defmodule Corpus.Orders.Support.CartClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Orders.Support.CartClient.Resource
  end
end

defmodule Corpus.Orders.Support.CartClient.Resource do
  use Ash.Resource, domain: Corpus.Orders.Support.CartClient.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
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
