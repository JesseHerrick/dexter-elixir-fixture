defmodule Corpus.Reports.Catalog.ClaimStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Catalog.ClaimStore.Resource
  end
end

defmodule Corpus.Reports.Catalog.ClaimStore.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Catalog.ClaimStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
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
