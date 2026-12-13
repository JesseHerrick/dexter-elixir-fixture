defprotocol Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Export,
  for: Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Export.export(
         record,
         options
       )}
    end
  end
end
