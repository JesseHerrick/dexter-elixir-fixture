defmodule Corpus.Catalog.Reports.Inventory.RecordCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Inventory.RecordCache.Resource
  end
end

defmodule Corpus.Catalog.Reports.Inventory.RecordCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Inventory.RecordCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:record_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
