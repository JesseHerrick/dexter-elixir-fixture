defmodule Corpus.Finance.Orders.ItemBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Orders.ItemBuilder.Resource
  end
end

defmodule Corpus.Finance.Orders.ItemBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Orders.ItemBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
