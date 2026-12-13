defprotocol Corpus.Finance.Support.AddressMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Support.AddressMapper.Export,
  for: Corpus.Finance.Support.AddressMapper.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Support.AddressMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Support.AddressMapper.Export.export(record, options)}
    end
  end
end
