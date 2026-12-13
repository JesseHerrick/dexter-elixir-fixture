defmodule Corpus.Catalog.Reports.Sales.Archive.Shared.Analytics.CartTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Sales.Archive.Shared.Analytics.CartTracker.Resource
  end
end

defmodule Corpus.Catalog.Reports.Sales.Archive.Shared.Analytics.CartTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Sales.Archive.Shared.Analytics.CartTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:cart_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
