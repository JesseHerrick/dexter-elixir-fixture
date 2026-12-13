defprotocol Corpus.Pricing.Reports.ParcelRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Reports.ParcelRegistry.Export,
  for: Corpus.Pricing.Reports.ParcelRegistry.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Reports.ParcelRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Reports.ParcelRegistry.Export.export(record, options)}
    end
  end
end
