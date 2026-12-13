defmodule Corpus.Finance.Pricing.TicketBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Pricing.TicketBuilder.Resource
  end
end

defmodule Corpus.Finance.Pricing.TicketBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Pricing.TicketBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:ticket_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_ticket_key, action: :read, get_by: [:ticket_key]
    define :create_record, action: :create, args: [:ticket_key]
  end
end
