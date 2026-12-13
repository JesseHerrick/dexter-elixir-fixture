defmodule Corpus.Orders.Pricing.AddressChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Pricing.AddressChecker.Resource
  end
end

defmodule Corpus.Orders.Pricing.AddressChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Pricing.AddressChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
