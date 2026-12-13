defprotocol Corpus.Inventory.Events.InvoiceStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Events.InvoiceStore.Export,
  for: Corpus.Inventory.Events.InvoiceStore.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Events.InvoiceStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Events.InvoiceStore.Export.export(record, options)}
    end
  end
end
