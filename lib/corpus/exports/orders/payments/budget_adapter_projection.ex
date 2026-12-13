defprotocol Corpus.Orders.Payments.BudgetAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Payments.BudgetAdapter.Export,
  for: Corpus.Orders.Payments.BudgetAdapter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Payments.BudgetAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Payments.BudgetAdapter.Export.export(record, options)}
    end
  end
end
