defmodule Corpus.Payments.Routing.Shared.ClaimChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Routing.Shared.ClaimChecker.Resource
  end
end

defmodule Corpus.Payments.Routing.Shared.ClaimChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Routing.Shared.ClaimChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
