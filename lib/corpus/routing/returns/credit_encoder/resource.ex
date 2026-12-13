defmodule Corpus.Routing.Returns.CreditEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Returns.CreditEncoder.Resource
  end
end

defmodule Corpus.Routing.Returns.CreditEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Returns.CreditEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
