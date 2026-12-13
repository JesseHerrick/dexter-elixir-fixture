defmodule Corpus.Ledger.Events.ItemChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Events.ItemChecker.Resource
  end
end

defmodule Corpus.Ledger.Events.ItemChecker.Resource do
  use Ash.Resource, domain: Corpus.Ledger.Events.ItemChecker.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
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
