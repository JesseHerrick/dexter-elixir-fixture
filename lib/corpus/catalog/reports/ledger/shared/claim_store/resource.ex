defmodule Corpus.Catalog.Reports.Ledger.Shared.ClaimStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Ledger.Shared.ClaimStore.Resource
  end
end

defmodule Corpus.Catalog.Reports.Ledger.Shared.ClaimStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Ledger.Shared.ClaimStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:claim_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
