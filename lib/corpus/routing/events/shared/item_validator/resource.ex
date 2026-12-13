defmodule Corpus.Routing.Events.Shared.ItemValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Events.Shared.ItemValidator.Resource
  end
end

defmodule Corpus.Routing.Events.Shared.ItemValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Events.Shared.ItemValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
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
