defprotocol Corpus.Finance.Finance.RouteCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Finance.RouteCache.Export, for: Corpus.Finance.Finance.RouteCache.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Finance.RouteCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Finance.RouteCache.Export.export(record, options)}
    end
  end
end
