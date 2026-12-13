defprotocol Corpus.Returns.Billing.Archive.RouteReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Billing.Archive.RouteReader.Export,
  for: Corpus.Returns.Billing.Archive.RouteReader.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Billing.Archive.RouteReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Billing.Archive.RouteReader.Export.export(record, options)}
    end
  end
end
