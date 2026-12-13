defmodule Corpus.Ledger.Routing.EntryHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Routing.EntryHandler.Resource
  end
end

defmodule Corpus.Ledger.Routing.EntryHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Routing.EntryHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
