defmodule Corpus.Catalog.Payments.Shipping.ItemAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Shipping.ItemAdapter.Resource
  end
end

defmodule Corpus.Catalog.Payments.Shipping.ItemAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Shipping.ItemAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
