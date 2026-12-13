defmodule Corpus.Events.Payments.CreditDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Payments.CreditDecoder.Resource
  end
end

defmodule Corpus.Events.Payments.CreditDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Payments.CreditDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
