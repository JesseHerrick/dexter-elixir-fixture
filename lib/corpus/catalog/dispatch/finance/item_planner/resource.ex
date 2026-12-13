defmodule Corpus.Catalog.Dispatch.Finance.ItemPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Finance.ItemPlanner.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Finance.ItemPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Finance.ItemPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
