defprotocol Corpus.Pricing.Returns.AddressWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Returns.AddressWriter.Export,
  for: Corpus.Pricing.Returns.AddressWriter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Returns.AddressWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Returns.AddressWriter.Export.export(record, options)}
    end
  end
end
