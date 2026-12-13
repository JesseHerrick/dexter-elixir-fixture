defprotocol Corpus.Events.Shipping.Analytics.BudgetFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Shipping.Analytics.BudgetFormatter.Export,
  for: Corpus.Events.Shipping.Analytics.BudgetFormatter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Shipping.Analytics.BudgetFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Shipping.Analytics.BudgetFormatter.Export.export(record, options)}
    end
  end
end
