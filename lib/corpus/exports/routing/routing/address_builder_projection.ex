defprotocol Corpus.Routing.Routing.AddressBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Routing.AddressBuilder.Export,
  for: Corpus.Routing.Routing.AddressBuilder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Routing.AddressBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Routing.AddressBuilder.Export.export(record, options)}
    end
  end
end
