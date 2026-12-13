defprotocol Corpus.Returns.Payments.BudgetRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Payments.BudgetRouter.Export,
  for: Corpus.Returns.Payments.BudgetRouter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Payments.BudgetRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Payments.BudgetRouter.Export.export(record, options)}
    end
  end
end
