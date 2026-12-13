defmodule Corpus.Sales.Reports.Archive.ItemDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Reports.Archive.ItemDecoder.Resource
  end
end

defmodule Corpus.Sales.Reports.Archive.ItemDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Reports.Archive.ItemDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
