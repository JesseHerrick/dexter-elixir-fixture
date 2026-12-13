defmodule Corpus.Catalog.Returns.Inventory.ClaimReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Inventory.ClaimReader.Resource
  end
end

defmodule Corpus.Catalog.Returns.Inventory.ClaimReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Inventory.ClaimReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:claim_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
