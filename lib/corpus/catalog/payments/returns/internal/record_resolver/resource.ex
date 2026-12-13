defmodule Corpus.Catalog.Payments.Returns.Internal.RecordResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Returns.Internal.RecordResolver.Resource
  end
end

defmodule Corpus.Catalog.Payments.Returns.Internal.RecordResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Returns.Internal.RecordResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
