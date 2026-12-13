defmodule Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Resource
  end
end

defmodule Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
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
