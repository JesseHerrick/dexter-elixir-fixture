defprotocol Corpus.Dispatch.Dispatch.ParcelHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Dispatch.ParcelHandler.Export,
  for: Corpus.Dispatch.Dispatch.ParcelHandler.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Dispatch.ParcelHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Dispatch.ParcelHandler.Export.export(record, options)}
    end
  end
end
