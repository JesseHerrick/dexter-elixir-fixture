defmodule Corpus.Inventory.Shipping.Regional.OrderClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Shipping.Regional.OrderClient.Resource
  end
end

defmodule Corpus.Inventory.Shipping.Regional.OrderClient.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Shipping.Regional.OrderClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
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
