defmodule Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Resource
  end
end

defmodule Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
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
