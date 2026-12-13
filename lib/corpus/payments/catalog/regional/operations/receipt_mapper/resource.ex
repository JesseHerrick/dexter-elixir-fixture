defmodule Corpus.Payments.Catalog.Regional.Operations.ReceiptMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Catalog.Regional.Operations.ReceiptMapper.Resource
  end
end

defmodule Corpus.Payments.Catalog.Regional.Operations.ReceiptMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Catalog.Regional.Operations.ReceiptMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
