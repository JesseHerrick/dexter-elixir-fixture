defmodule Corpus.Catalog.Payments.Reports.Operations.AddressDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Reports.Operations.AddressDecoder.Resource
  end
end

defmodule Corpus.Catalog.Payments.Reports.Operations.AddressDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Reports.Operations.AddressDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:address_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
