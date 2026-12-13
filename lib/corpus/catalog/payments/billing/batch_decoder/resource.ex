defmodule Corpus.Catalog.Payments.Billing.BatchDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Billing.BatchDecoder.Resource
  end
end

defmodule Corpus.Catalog.Payments.Billing.BatchDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Billing.BatchDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:batch_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
