defmodule Corpus.Catalog.Support.Shipping.RecordChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Shipping.RecordChecker.Resource
  end
end

defmodule Corpus.Catalog.Support.Shipping.RecordChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Shipping.RecordChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
