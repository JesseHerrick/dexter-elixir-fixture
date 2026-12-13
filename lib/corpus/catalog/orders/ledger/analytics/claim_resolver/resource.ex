defmodule Corpus.Catalog.Orders.Ledger.Analytics.ClaimResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Ledger.Analytics.ClaimResolver.Resource
  end
end

defmodule Corpus.Catalog.Orders.Ledger.Analytics.ClaimResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Ledger.Analytics.ClaimResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:claim_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
