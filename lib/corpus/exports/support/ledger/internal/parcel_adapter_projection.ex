defprotocol Corpus.Support.Ledger.Internal.ParcelAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Ledger.Internal.ParcelAdapter.Export,
  for: Corpus.Support.Ledger.Internal.ParcelAdapter.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Ledger.Internal.ParcelAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Ledger.Internal.ParcelAdapter.Export.export(record, options)}
    end
  end
end
