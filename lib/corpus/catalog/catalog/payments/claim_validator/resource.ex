defmodule Corpus.Catalog.Catalog.Payments.ClaimValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Payments.ClaimValidator.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Payments.ClaimValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Payments.ClaimValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
