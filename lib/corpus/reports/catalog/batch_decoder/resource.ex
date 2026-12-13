defmodule Corpus.Reports.Catalog.BatchDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Catalog.BatchDecoder.Resource
  end
end

defmodule Corpus.Reports.Catalog.BatchDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Catalog.BatchDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
