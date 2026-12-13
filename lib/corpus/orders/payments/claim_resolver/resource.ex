defmodule Corpus.Orders.Payments.ClaimResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Payments.ClaimResolver.Resource
  end
end

defmodule Corpus.Orders.Payments.ClaimResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Payments.ClaimResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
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
