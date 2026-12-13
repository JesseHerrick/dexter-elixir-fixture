defmodule Corpus.Shipping.Inventory.Shared.BatchBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Inventory.Shared.BatchBuilder.Resource
  end
end

defmodule Corpus.Shipping.Inventory.Shared.BatchBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Inventory.Shared.BatchBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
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
