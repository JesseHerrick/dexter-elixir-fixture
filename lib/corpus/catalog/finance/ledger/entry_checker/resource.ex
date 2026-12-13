defmodule Corpus.Catalog.Finance.Ledger.EntryChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Ledger.EntryChecker.Resource
  end
end

defmodule Corpus.Catalog.Finance.Ledger.EntryChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Ledger.EntryChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
