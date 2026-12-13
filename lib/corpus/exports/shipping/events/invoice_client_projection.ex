defprotocol Corpus.Shipping.Events.InvoiceClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Events.InvoiceClient.Export,
  for: Corpus.Shipping.Events.InvoiceClient.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Events.InvoiceClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Events.InvoiceClient.Export.export(record, options)}
    end
  end
end
