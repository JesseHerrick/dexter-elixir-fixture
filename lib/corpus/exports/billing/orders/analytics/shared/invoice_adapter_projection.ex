defprotocol Corpus.Billing.Orders.Analytics.Shared.InvoiceAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Orders.Analytics.Shared.InvoiceAdapter.Export,
  for: Corpus.Billing.Orders.Analytics.Shared.InvoiceAdapter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Orders.Analytics.Shared.InvoiceAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Orders.Analytics.Shared.InvoiceAdapter.Export.export(record, options)}
    end
  end
end
