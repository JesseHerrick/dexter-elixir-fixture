defmodule Corpus.Dispatch.Routing.Regional.OrderWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Routing.Regional.OrderWriter.Resource
  end
end

defmodule Corpus.Dispatch.Routing.Regional.OrderWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Routing.Regional.OrderWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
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
