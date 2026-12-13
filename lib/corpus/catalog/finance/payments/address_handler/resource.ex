defmodule Corpus.Catalog.Finance.Payments.AddressHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Payments.AddressHandler.Resource
  end
end

defmodule Corpus.Catalog.Finance.Payments.AddressHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Payments.AddressHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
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
