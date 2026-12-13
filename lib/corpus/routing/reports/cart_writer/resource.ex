defmodule Corpus.Routing.Reports.CartWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Reports.CartWriter.Resource
  end
end

defmodule Corpus.Routing.Reports.CartWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Reports.CartWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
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
