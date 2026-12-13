defmodule Corpus.Catalog.Dispatch.Ledger.Archive.Regional.ClaimCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Ledger.Archive.Regional.ClaimCache.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Ledger.Archive.Regional.ClaimCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Ledger.Archive.Regional.ClaimCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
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
