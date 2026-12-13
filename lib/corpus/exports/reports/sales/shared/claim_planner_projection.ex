defprotocol Corpus.Reports.Sales.Shared.ClaimPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Sales.Shared.ClaimPlanner.Export,
  for: Corpus.Reports.Sales.Shared.ClaimPlanner.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Sales.Shared.ClaimPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Sales.Shared.ClaimPlanner.Export.export(record, options)}
    end
  end
end
