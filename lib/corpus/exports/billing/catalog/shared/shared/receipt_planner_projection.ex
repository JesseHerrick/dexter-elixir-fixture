defprotocol Corpus.Billing.Catalog.Shared.Shared.ReceiptPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Catalog.Shared.Shared.ReceiptPlanner.Export,
  for: Corpus.Billing.Catalog.Shared.Shared.ReceiptPlanner.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Catalog.Shared.Shared.ReceiptPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Catalog.Shared.Shared.ReceiptPlanner.Export.export(record, options)}
    end
  end
end
