defmodule Corpus.Orders.Payments.OrderCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Payments.OrderCache.Resource
  end
end

defmodule Corpus.Orders.Payments.OrderCache.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Payments.OrderCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
