defprotocol Corpus.Dispatch.Routing.BudgetMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Routing.BudgetMapper.Export,
  for: Corpus.Dispatch.Routing.BudgetMapper.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Routing.BudgetMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Routing.BudgetMapper.Export.export(record, options)}
    end
  end
end
