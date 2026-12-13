defmodule Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
