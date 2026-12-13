defmodule Corpus.Routing.Reports.EntryRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Reports.EntryRegistry.Resource
  end
end

defmodule Corpus.Routing.Reports.EntryRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Reports.EntryRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:entry_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
