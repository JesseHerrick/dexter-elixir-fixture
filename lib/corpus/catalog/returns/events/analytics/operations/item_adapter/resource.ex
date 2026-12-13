defmodule Corpus.Catalog.Returns.Events.Analytics.Operations.ItemAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Events.Analytics.Operations.ItemAdapter.Resource
  end
end

defmodule Corpus.Catalog.Returns.Events.Analytics.Operations.ItemAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Events.Analytics.Operations.ItemAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
