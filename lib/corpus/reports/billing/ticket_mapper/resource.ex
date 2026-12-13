defmodule Corpus.Reports.Billing.TicketMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Billing.TicketMapper.Resource
  end
end

defmodule Corpus.Reports.Billing.TicketMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Billing.TicketMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:ticket_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_ticket_key, action: :read, get_by: [:ticket_key]
    define :create_record, action: :create, args: [:ticket_key]
  end
end
