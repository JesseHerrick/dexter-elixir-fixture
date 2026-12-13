defprotocol Corpus.Payments.Reports.Operations.Analytics.AddressResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Reports.Operations.Analytics.AddressResolver.Export,
  for: Corpus.Payments.Reports.Operations.Analytics.AddressResolver.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Reports.Operations.Analytics.AddressResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Reports.Operations.Analytics.AddressResolver.Export.export(record, options)}
    end
  end
end
