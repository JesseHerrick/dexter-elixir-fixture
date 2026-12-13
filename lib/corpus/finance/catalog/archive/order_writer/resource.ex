defmodule Corpus.Finance.Catalog.Archive.OrderWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Catalog.Archive.OrderWriter.Resource
  end
end

defmodule Corpus.Finance.Catalog.Archive.OrderWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Catalog.Archive.OrderWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
