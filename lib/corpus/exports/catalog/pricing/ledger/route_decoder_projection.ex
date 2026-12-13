defprotocol Corpus.Catalog.Pricing.Ledger.RouteDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Ledger.RouteDecoder.Export,
  for: Corpus.Catalog.Pricing.Ledger.RouteDecoder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Ledger.RouteDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Ledger.RouteDecoder.Export.export(record, options)}
    end
  end
end
