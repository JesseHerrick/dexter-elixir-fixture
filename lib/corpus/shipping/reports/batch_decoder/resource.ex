defmodule Corpus.Shipping.Reports.BatchDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Reports.BatchDecoder.Resource
  end
end

defmodule Corpus.Shipping.Reports.BatchDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Reports.BatchDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
