defprotocol Corpus.Catalog.Orders.Reports.Analytics.ClaimRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Reports.Analytics.ClaimRegistry.Export,
  for: Corpus.Catalog.Orders.Reports.Analytics.ClaimRegistry.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Reports.Analytics.ClaimRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Orders.Reports.Analytics.ClaimRegistry.Export.export(record, options)}
    end
  end
end
