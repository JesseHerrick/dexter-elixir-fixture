defprotocol Corpus.Dispatch.Ledger.Archive.Shared.AddressPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Ledger.Archive.Shared.AddressPlanner.Export,
  for: Corpus.Dispatch.Ledger.Archive.Shared.AddressPlanner.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Ledger.Archive.Shared.AddressPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Ledger.Archive.Shared.AddressPlanner.Export.export(record, options)}
    end
  end
end
