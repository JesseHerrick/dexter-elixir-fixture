defprotocol Corpus.Support.Support.RouteEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Support.RouteEncoder.Export,
  for: Corpus.Support.Support.RouteEncoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Support.RouteEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Support.RouteEncoder.Export.export(record, options)}
    end
  end
end
