defprotocol Corpus.Shipping.Pricing.BudgetWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Pricing.BudgetWriter.Export,
  for: Corpus.Shipping.Pricing.BudgetWriter.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Pricing.BudgetWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Pricing.BudgetWriter.Export.export(record, options)}
    end
  end
end
