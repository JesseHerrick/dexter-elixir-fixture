defmodule Corpus.Finance.Dispatch.OrderFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Dispatch.OrderFormatter.Resource
  end
end

defmodule Corpus.Finance.Dispatch.OrderFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Dispatch.OrderFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
