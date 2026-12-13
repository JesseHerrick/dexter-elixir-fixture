defprotocol Corpus.Billing.Inventory.CartStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Inventory.CartStore.Export,
  for: Corpus.Billing.Inventory.CartStore.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Inventory.CartStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Inventory.CartStore.Export.export(record, options)}
    end
  end
end
