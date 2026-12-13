defprotocol Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Export,
  for: Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Export.export(record, options)}
    end
  end
end
