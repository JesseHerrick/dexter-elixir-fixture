defmodule Corpus.Reports.Payments.ItemReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Payments.ItemReader.Resource
  end
end

defmodule Corpus.Reports.Payments.ItemReader.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Payments.ItemReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
