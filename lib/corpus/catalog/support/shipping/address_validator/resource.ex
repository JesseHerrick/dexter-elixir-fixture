defmodule Corpus.Catalog.Support.Shipping.AddressValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Shipping.AddressValidator.Resource
  end
end

defmodule Corpus.Catalog.Support.Shipping.AddressValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Shipping.AddressValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:address_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
