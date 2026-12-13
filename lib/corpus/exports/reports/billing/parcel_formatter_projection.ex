defprotocol Corpus.Reports.Billing.ParcelFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Billing.ParcelFormatter.Export,
  for: Corpus.Reports.Billing.ParcelFormatter.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Billing.ParcelFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Billing.ParcelFormatter.Export.export(record, options)}
    end
  end
end
