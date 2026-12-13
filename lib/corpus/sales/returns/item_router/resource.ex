defmodule Corpus.Sales.Returns.ItemRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Sales.Returns.ItemRouter.Resource
  end
end

defmodule Corpus.Sales.Returns.ItemRouter.Resource do
  use Ash.Resource, domain: Corpus.Sales.Returns.ItemRouter.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end

  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
