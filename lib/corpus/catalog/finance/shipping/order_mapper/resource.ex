defmodule Corpus.Catalog.Finance.Shipping.OrderMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Shipping.OrderMapper.Resource
  end
end

defmodule Corpus.Catalog.Finance.Shipping.OrderMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Shipping.OrderMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
