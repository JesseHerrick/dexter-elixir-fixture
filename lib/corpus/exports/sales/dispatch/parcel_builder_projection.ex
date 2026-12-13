defprotocol Corpus.Sales.Dispatch.ParcelBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Dispatch.ParcelBuilder.Export,
  for: Corpus.Sales.Dispatch.ParcelBuilder.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Dispatch.ParcelBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Dispatch.ParcelBuilder.Export.export(record, options)}
    end
  end
end
