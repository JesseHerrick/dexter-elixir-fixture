defmodule Corpus.Billing.Payments.AddressHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Payments.AddressHandler.Resource
  end
end

defmodule Corpus.Billing.Payments.AddressHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Payments.AddressHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
