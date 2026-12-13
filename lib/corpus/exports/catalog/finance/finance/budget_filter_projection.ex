defprotocol Corpus.Catalog.Finance.Finance.BudgetFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Finance.Finance.BudgetFilter.Export,
  for: Corpus.Catalog.Finance.Finance.BudgetFilter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Finance.Finance.BudgetFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Finance.Finance.BudgetFilter.Export.export(record, options)}
    end
  end
end
