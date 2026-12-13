defmodule Corpus.Dispatch.Dispatch.CartStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Dispatch.CartStore.Resource
  end
end

defmodule Corpus.Dispatch.Dispatch.CartStore.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Dispatch.CartStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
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
