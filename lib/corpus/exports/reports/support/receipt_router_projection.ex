defprotocol Corpus.Reports.Support.ReceiptRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Support.ReceiptRouter.Export,
  for: Corpus.Reports.Support.ReceiptRouter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Support.ReceiptRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Support.ReceiptRouter.Export.export(record, options)}
    end
  end
end
