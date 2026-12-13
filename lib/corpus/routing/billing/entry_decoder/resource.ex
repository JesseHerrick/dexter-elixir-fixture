defmodule Corpus.Routing.Billing.EntryDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Billing.EntryDecoder.Resource
  end
end

defmodule Corpus.Routing.Billing.EntryDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Billing.EntryDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
