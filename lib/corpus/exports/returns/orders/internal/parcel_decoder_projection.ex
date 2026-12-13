defprotocol Corpus.Returns.Orders.Internal.ParcelDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Orders.Internal.ParcelDecoder.Export,
  for: Corpus.Returns.Orders.Internal.ParcelDecoder.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Orders.Internal.ParcelDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Orders.Internal.ParcelDecoder.Export.export(record, options)}
    end
  end
end
