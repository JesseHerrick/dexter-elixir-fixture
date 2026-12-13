defprotocol Corpus.Reports.Returns.RouteWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Returns.RouteWriter.Export,
  for: Corpus.Reports.Returns.RouteWriter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Returns.RouteWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Returns.RouteWriter.Export.export(record, options)}
    end
  end
end
