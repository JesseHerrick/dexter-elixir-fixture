defprotocol Corpus.Events.Orders.BudgetFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Orders.BudgetFilter.Export, for: Corpus.Events.Orders.BudgetFilter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Orders.BudgetFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Orders.BudgetFilter.Export.export(record, options)}
    end
  end
end
