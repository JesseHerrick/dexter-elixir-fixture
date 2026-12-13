defprotocol Corpus.Inventory.Events.RouteDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Events.RouteDecoder.Export,
  for: Corpus.Inventory.Events.RouteDecoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Events.RouteDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Events.RouteDecoder.Export.export(record, options)}
    end
  end
end
