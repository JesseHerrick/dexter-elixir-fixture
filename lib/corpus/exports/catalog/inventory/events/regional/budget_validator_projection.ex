defprotocol Corpus.Catalog.Inventory.Events.Regional.BudgetValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Events.Regional.BudgetValidator.Export,
  for: Corpus.Catalog.Inventory.Events.Regional.BudgetValidator.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Events.Regional.BudgetValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Events.Regional.BudgetValidator.Export.export(record, options)}
    end
  end
end
