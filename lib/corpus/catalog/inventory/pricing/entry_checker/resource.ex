defmodule Corpus.Catalog.Inventory.Pricing.EntryChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Pricing.EntryChecker.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Pricing.EntryChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Pricing.EntryChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
