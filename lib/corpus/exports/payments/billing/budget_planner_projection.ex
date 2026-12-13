defprotocol Corpus.Payments.Billing.BudgetPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Billing.BudgetPlanner.Export,
  for: Corpus.Payments.Billing.BudgetPlanner.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Billing.BudgetPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Billing.BudgetPlanner.Export.export(record, options)}
    end
  end
end
