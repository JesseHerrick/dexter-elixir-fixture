defprotocol Corpus.Catalog.Reports.Catalog.Operations.BudgetWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Catalog.Operations.BudgetWriter.Export,
  for: Corpus.Catalog.Reports.Catalog.Operations.BudgetWriter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Catalog.Operations.BudgetWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Reports.Catalog.Operations.BudgetWriter.Export.export(record, options)}
    end
  end
end
