defprotocol Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Export,
  for: Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Export.export(
         record,
         options
       )}
    end
  end
end
