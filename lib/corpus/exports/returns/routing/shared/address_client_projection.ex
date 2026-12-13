defprotocol Corpus.Returns.Routing.Shared.AddressClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Routing.Shared.AddressClient.Export,
  for: Corpus.Returns.Routing.Shared.AddressClient.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Routing.Shared.AddressClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Routing.Shared.AddressClient.Export.export(record, options)}
    end
  end
end
