defmodule Corpus.Catalog.Catalog.Events.ReceiptHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Events.ReceiptHandler.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Events.ReceiptHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Events.ReceiptHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:receipt_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_receipt_key, action: :read, get_by: [:receipt_key]
    define :create_record, action: :create, args: [:receipt_key]
  end
end
