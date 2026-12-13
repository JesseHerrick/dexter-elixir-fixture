defprotocol Corpus.Reports.Orders.ParcelWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Orders.ParcelWriter.Export,
  for: Corpus.Reports.Orders.ParcelWriter.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Orders.ParcelWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Orders.ParcelWriter.Export.export(record, options)}
    end
  end
end
