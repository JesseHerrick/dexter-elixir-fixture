defprotocol Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Export,
  for: Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Export.export(
         record,
         options
       )}
    end
  end
end
