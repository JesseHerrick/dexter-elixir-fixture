defmodule Corpus.Inventory.Returns.EntryCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Returns.EntryCache.Resource
  end
end

defmodule Corpus.Inventory.Returns.EntryCache.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Returns.EntryCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:entry_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
