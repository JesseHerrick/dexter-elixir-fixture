defmodule Corpus.Catalog.Finance.Inventory.Regional.Operations.EntryDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Inventory.Regional.Operations.EntryDecoder.Resource
  end
end

defmodule Corpus.Catalog.Finance.Inventory.Regional.Operations.EntryDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Inventory.Regional.Operations.EntryDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
