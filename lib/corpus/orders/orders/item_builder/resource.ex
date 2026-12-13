defmodule Corpus.Orders.Orders.ItemBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Orders.Orders.ItemBuilder.Resource
  end
end

defmodule Corpus.Orders.Orders.ItemBuilder.Resource do
  use Ash.Resource, domain: Corpus.Orders.Orders.ItemBuilder.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end

  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
