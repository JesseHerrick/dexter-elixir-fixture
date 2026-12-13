defmodule Corpus.Catalog.Payments.Shipping.Archive.RecordReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Shipping.Archive.RecordReader.Resource
  end
end

defmodule Corpus.Catalog.Payments.Shipping.Archive.RecordReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Shipping.Archive.RecordReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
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
