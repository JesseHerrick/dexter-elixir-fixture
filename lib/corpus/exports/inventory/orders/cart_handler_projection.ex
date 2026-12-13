defprotocol Corpus.Inventory.Orders.CartHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Orders.CartHandler.Export,
  for: Corpus.Inventory.Orders.CartHandler.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Orders.CartHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Orders.CartHandler.Export.export(record, options)}
    end
  end
end
