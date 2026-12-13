defprotocol Corpus.Events.Ledger.Archive.AddressEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Ledger.Archive.AddressEncoder.Export,
  for: Corpus.Events.Ledger.Archive.AddressEncoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Ledger.Archive.AddressEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Ledger.Archive.AddressEncoder.Export.export(record, options)}
    end
  end
end
