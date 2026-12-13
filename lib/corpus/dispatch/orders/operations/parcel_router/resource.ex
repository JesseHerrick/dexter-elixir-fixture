defmodule Corpus.Dispatch.Orders.Operations.ParcelRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Orders.Operations.ParcelRouter.Resource
  end
end

defmodule Corpus.Dispatch.Orders.Operations.ParcelRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Orders.Operations.ParcelRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
