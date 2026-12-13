defprotocol Corpus.Support.Shipping.Internal.BudgetFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Shipping.Internal.BudgetFormatter.Export,
  for: Corpus.Support.Shipping.Internal.BudgetFormatter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Shipping.Internal.BudgetFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Shipping.Internal.BudgetFormatter.Export.export(record, options)}
    end
  end
end
