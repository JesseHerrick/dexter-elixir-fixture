defmodule Corpus.Events.Shipping.Shared.ItemValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Shipping.Shared.ItemValidator.Resource
  end
end

defmodule Corpus.Events.Shipping.Shared.ItemValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Shipping.Shared.ItemValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
