defmodule Corpus.Catalog.Catalog.Pricing.OrderValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Pricing.OrderValidator.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Pricing.OrderValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Pricing.OrderValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
