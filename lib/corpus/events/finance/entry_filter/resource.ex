defmodule Corpus.Events.Finance.EntryFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Finance.EntryFilter.Resource
  end
end

defmodule Corpus.Events.Finance.EntryFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Finance.EntryFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
