defmodule Corpus.Routing.Catalog.InvoiceDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Catalog.InvoiceDecoder.Resource
  end
end

defmodule Corpus.Routing.Catalog.InvoiceDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Catalog.InvoiceDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :invoice_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:invoice_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_invoice_key, action: :read, get_by: [:invoice_key]
    define :create_record, action: :create, args: [:invoice_key]
  end
end
