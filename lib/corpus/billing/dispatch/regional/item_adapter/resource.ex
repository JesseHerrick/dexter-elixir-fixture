defmodule Corpus.Billing.Dispatch.Regional.ItemAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Dispatch.Regional.ItemAdapter.Resource
  end
end

defmodule Corpus.Billing.Dispatch.Regional.ItemAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Dispatch.Regional.ItemAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
