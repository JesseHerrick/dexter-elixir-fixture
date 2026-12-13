defmodule Corpus.Pricing.Routing.ClaimAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Routing.ClaimAdapter.Resource
  end
end

defmodule Corpus.Pricing.Routing.ClaimAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Routing.ClaimAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
