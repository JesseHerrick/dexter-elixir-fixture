defprotocol Corpus.Catalog.Catalog.Reports.BudgetTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Reports.BudgetTracker.Export,
  for: Corpus.Catalog.Catalog.Reports.BudgetTracker.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Reports.BudgetTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Catalog.Reports.BudgetTracker.Export.export(record, options)}
    end
  end
end
