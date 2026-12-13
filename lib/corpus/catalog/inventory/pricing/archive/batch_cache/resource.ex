defmodule Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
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
