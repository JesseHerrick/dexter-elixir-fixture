defprotocol Corpus.Routing.Support.Archive.BudgetClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Support.Archive.BudgetClient.Export,
  for: Corpus.Routing.Support.Archive.BudgetClient.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Support.Archive.BudgetClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Support.Archive.BudgetClient.Export.export(record, options)}
    end
  end
end
