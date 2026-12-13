defmodule Corpus.Routing.Returns.Shared.ItemChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Returns.Shared.ItemChecker.Resource
  end
end

defmodule Corpus.Routing.Returns.Shared.ItemChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Returns.Shared.ItemChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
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
