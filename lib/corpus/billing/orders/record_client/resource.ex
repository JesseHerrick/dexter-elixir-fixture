defmodule Corpus.Billing.Orders.RecordClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Orders.RecordClient.Resource
  end
end

defmodule Corpus.Billing.Orders.RecordClient.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Orders.RecordClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
