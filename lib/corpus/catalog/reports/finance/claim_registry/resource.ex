defmodule Corpus.Catalog.Reports.Finance.ClaimRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Finance.ClaimRegistry.Resource
  end
end

defmodule Corpus.Catalog.Reports.Finance.ClaimRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Finance.ClaimRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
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
