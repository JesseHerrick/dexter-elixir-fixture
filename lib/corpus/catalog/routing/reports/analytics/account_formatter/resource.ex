defmodule Corpus.Catalog.Routing.Reports.Analytics.AccountFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Reports.Analytics.AccountFormatter.Resource
  end
end

defmodule Corpus.Catalog.Routing.Reports.Analytics.AccountFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Reports.Analytics.AccountFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:account_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
