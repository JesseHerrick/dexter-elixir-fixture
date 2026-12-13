defmodule Corpus.Catalog.Pricing.ClaimRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.ClaimRegistry.Resource
  end
end

defmodule Corpus.Catalog.Pricing.ClaimRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.ClaimRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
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
