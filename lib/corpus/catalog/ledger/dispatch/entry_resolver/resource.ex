defmodule Corpus.Catalog.Ledger.Dispatch.EntryResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Ledger.Dispatch.EntryResolver.Resource
  end
end

defmodule Corpus.Catalog.Ledger.Dispatch.EntryResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Ledger.Dispatch.EntryResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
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
