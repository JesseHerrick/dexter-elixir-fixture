defprotocol Corpus.Returns.Catalog.Internal.Archive.Shared.BudgetStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Catalog.Internal.Archive.Shared.BudgetStore.Export,
  for: Corpus.Returns.Catalog.Internal.Archive.Shared.BudgetStore.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Catalog.Internal.Archive.Shared.BudgetStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Returns.Catalog.Internal.Archive.Shared.BudgetStore.Export.export(record, options)}
    end
  end
end
