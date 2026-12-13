defprotocol Corpus.Finance.Catalog.ReceiptAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Catalog.ReceiptAdapter.Export,
  for: Corpus.Finance.Catalog.ReceiptAdapter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Catalog.ReceiptAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Catalog.ReceiptAdapter.Export.export(record, options)}
    end
  end
end
