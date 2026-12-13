defmodule Corpus.Pricing.Dispatch.ItemRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Dispatch.ItemRouter.Resource
  end
end

defmodule Corpus.Pricing.Dispatch.ItemRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Dispatch.ItemRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
