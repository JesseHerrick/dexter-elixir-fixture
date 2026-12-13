defmodule Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.Resource
  end
end

defmodule Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
