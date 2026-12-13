defprotocol Corpus.Catalog.Pricing.Reports.OrderPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Reports.OrderPlanner.Export,
  for: Corpus.Catalog.Pricing.Reports.OrderPlanner.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Reports.OrderPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Reports.OrderPlanner.Export.export(record, options)}
    end
  end
end
