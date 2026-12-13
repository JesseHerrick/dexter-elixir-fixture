defmodule Corpus.Finance.Reports.EntryRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Reports.EntryRegistry.Resource
  end
end

defmodule Corpus.Finance.Reports.EntryRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Reports.EntryRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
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
