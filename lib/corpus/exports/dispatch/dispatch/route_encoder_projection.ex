defprotocol Corpus.Dispatch.Dispatch.RouteEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Dispatch.RouteEncoder.Export,
  for: Corpus.Dispatch.Dispatch.RouteEncoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Dispatch.RouteEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Dispatch.RouteEncoder.Export.export(record, options)}
    end
  end
end
