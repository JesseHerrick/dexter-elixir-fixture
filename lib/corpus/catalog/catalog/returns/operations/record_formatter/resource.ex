defmodule Corpus.Catalog.Catalog.Returns.Operations.RecordFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Returns.Operations.RecordFormatter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Returns.Operations.RecordFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Returns.Operations.RecordFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:record_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
