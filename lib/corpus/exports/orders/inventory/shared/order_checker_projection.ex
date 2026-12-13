defprotocol Corpus.Orders.Inventory.Shared.OrderChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Inventory.Shared.OrderChecker.Export,
  for: Corpus.Orders.Inventory.Shared.OrderChecker.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Inventory.Shared.OrderChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Inventory.Shared.OrderChecker.Export.export(record, options)}
    end
  end
end
