defprotocol Corpus.Ledger.Ledger.Regional.AddressClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Ledger.Regional.AddressClient.Export,
  for: Corpus.Ledger.Ledger.Regional.AddressClient.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Ledger.Regional.AddressClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Ledger.Regional.AddressClient.Export.export(record, options)}
    end
  end
end
