defprotocol Corpus.Inventory.Reports.BudgetValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Reports.BudgetValidator.Export,
  for: Corpus.Inventory.Reports.BudgetValidator.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Reports.BudgetValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Reports.BudgetValidator.Export.export(record, options)}
    end
  end
end
