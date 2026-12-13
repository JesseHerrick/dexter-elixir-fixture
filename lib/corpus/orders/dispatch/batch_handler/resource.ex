defmodule Corpus.Orders.Dispatch.BatchHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Dispatch.BatchHandler.Resource
  end
end

defmodule Corpus.Orders.Dispatch.BatchHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Dispatch.BatchHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
