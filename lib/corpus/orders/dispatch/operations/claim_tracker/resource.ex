defmodule Corpus.Orders.Dispatch.Operations.ClaimTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Dispatch.Operations.ClaimTracker.Resource
  end
end

defmodule Corpus.Orders.Dispatch.Operations.ClaimTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Dispatch.Operations.ClaimTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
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
