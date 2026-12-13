defprotocol Corpus.Catalog.Support.Sales.BudgetFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Sales.BudgetFormatter.Export,
  for: Corpus.Catalog.Support.Sales.BudgetFormatter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Sales.BudgetFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Sales.BudgetFormatter.Export.export(record, options)}
    end
  end
end
