defmodule Corpus.Payments.Support.Operations.ParcelRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Support.Operations.ParcelRouter.Resource
  end
end

defmodule Corpus.Payments.Support.Operations.ParcelRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Support.Operations.ParcelRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
