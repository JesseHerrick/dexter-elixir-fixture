defprotocol Corpus.Reports.Shipping.Archive.Archive.AccountDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Shipping.Archive.Archive.AccountDecoder.Export,
  for: Corpus.Reports.Shipping.Archive.Archive.AccountDecoder.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Shipping.Archive.Archive.AccountDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Shipping.Archive.Archive.AccountDecoder.Export.export(record, options)}
    end
  end
end
