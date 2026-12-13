defprotocol Corpus.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.Export,
  for: Corpus.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.Export.export(
         record,
         options
       )}
    end
  end
end
