defprotocol Corpus.Events.Inventory.Shared.OrderTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Inventory.Shared.OrderTracker.Export,
  for: Corpus.Events.Inventory.Shared.OrderTracker.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Inventory.Shared.OrderTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Inventory.Shared.OrderTracker.Export.export(record, options)}
    end
  end
end
