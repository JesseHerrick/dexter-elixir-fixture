defmodule Corpus.Support.Orders.OrderStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Orders.OrderStore.Resource
  end
end

defmodule Corpus.Support.Orders.OrderStore.Resource do
  use Ash.Resource, domain: Corpus.Support.Orders.OrderStore.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
