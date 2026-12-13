defprotocol Corpus.Orders.Dispatch.ParcelDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Dispatch.ParcelDecoder.Export,
  for: Corpus.Orders.Dispatch.ParcelDecoder.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Dispatch.ParcelDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Dispatch.ParcelDecoder.Export.export(record, options)}
    end
  end
end
