defmodule Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
