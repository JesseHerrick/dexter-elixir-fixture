defprotocol Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Export,
  for: Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Schema do
  def export(%{id: id, budget_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Export.export(
         record,
         options
       )}
    end
  end
end
