defprotocol Corpus.Sales.Pricing.AddressDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Pricing.AddressDecoder.Export,
  for: Corpus.Sales.Pricing.AddressDecoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Pricing.AddressDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Pricing.AddressDecoder.Export.export(record, options)}
    end
  end
end
