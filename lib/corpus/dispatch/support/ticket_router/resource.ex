defmodule Corpus.Dispatch.Support.TicketRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Support.TicketRouter.Resource
  end
end

defmodule Corpus.Dispatch.Support.TicketRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Support.TicketRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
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
