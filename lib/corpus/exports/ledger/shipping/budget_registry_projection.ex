defprotocol Corpus.Ledger.Shipping.BudgetRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Shipping.BudgetRegistry.Export,
  for: Corpus.Ledger.Shipping.BudgetRegistry.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Shipping.BudgetRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Shipping.BudgetRegistry.Export.export(record, options)}
    end
  end
end
