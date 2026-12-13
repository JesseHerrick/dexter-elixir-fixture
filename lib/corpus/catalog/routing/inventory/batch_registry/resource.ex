defmodule Corpus.Catalog.Routing.Inventory.BatchRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Inventory.BatchRegistry.Resource
  end
end

defmodule Corpus.Catalog.Routing.Inventory.BatchRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Inventory.BatchRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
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
