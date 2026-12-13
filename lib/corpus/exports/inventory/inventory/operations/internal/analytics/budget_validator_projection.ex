defprotocol Corpus.Inventory.Inventory.Operations.Internal.Analytics.BudgetValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Inventory.Operations.Internal.Analytics.BudgetValidator.Export,
  for: Corpus.Inventory.Inventory.Operations.Internal.Analytics.BudgetValidator.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Inventory.Operations.Internal.Analytics.BudgetValidator.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Inventory.Inventory.Operations.Internal.Analytics.BudgetValidator.Export.export(
         record,
         options
       )}
    end
  end
end
