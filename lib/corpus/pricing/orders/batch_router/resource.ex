defmodule Corpus.Pricing.Orders.BatchRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Orders.BatchRouter.Resource
  end
end

defmodule Corpus.Pricing.Orders.BatchRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Orders.BatchRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
