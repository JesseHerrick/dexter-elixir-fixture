defprotocol Corpus.Catalog.Orders.Pricing.Operations.BudgetPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Pricing.Operations.BudgetPlanner.Export,
  for: Corpus.Catalog.Orders.Pricing.Operations.BudgetPlanner.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Pricing.Operations.BudgetPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Orders.Pricing.Operations.BudgetPlanner.Export.export(record, options)}
    end
  end
end
