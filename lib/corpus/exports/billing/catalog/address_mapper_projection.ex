defprotocol Corpus.Billing.Catalog.AddressMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Catalog.AddressMapper.Export,
  for: Corpus.Billing.Catalog.AddressMapper.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Catalog.AddressMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Catalog.AddressMapper.Export.export(record, options)}
    end
  end
end
