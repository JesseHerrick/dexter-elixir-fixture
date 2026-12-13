defmodule Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Resource
  end
end

defmodule Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Finance.Analytics.Internal.Regional.OrderValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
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
