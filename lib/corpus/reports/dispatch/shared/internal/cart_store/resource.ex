defmodule Corpus.Reports.Dispatch.Shared.Internal.CartStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Dispatch.Shared.Internal.CartStore.Resource
  end
end

defmodule Corpus.Reports.Dispatch.Shared.Internal.CartStore.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Dispatch.Shared.Internal.CartStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
