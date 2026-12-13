defmodule Corpus.Orders.Support.BatchBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Support.BatchBuilder.Resource
  end
end

defmodule Corpus.Orders.Support.BatchBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Support.BatchBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
