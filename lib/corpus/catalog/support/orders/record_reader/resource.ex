defmodule Corpus.Catalog.Support.Orders.RecordReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Orders.RecordReader.Resource
  end
end

defmodule Corpus.Catalog.Support.Orders.RecordReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Orders.RecordReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
