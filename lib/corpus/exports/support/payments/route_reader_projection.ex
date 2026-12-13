defprotocol Corpus.Support.Payments.RouteReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Payments.RouteReader.Export,
  for: Corpus.Support.Payments.RouteReader.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Payments.RouteReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Payments.RouteReader.Export.export(record, options)}
    end
  end
end
