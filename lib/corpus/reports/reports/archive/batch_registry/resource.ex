defmodule Corpus.Reports.Reports.Archive.BatchRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Reports.Archive.BatchRegistry.Resource
  end
end

defmodule Corpus.Reports.Reports.Archive.BatchRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Reports.Archive.BatchRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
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
