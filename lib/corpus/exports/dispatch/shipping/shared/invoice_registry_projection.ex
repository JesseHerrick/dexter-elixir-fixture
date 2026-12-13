defprotocol Corpus.Dispatch.Shipping.Shared.InvoiceRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Shipping.Shared.InvoiceRegistry.Export,
  for: Corpus.Dispatch.Shipping.Shared.InvoiceRegistry.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Shipping.Shared.InvoiceRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Shipping.Shared.InvoiceRegistry.Export.export(record, options)}
    end
  end
end
