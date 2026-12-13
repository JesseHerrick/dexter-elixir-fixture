defmodule Corpus.Ledger.Payments.Operations.EntryHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Payments.Operations.EntryHandler.Resource
  end
end

defmodule Corpus.Ledger.Payments.Operations.EntryHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Payments.Operations.EntryHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
