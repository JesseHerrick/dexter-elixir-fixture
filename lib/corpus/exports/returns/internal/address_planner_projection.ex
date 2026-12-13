defprotocol Corpus.Returns.Internal.AddressPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Internal.AddressPlanner.Export,
  for: Corpus.Returns.Internal.AddressPlanner.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Internal.AddressPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Internal.AddressPlanner.Export.export(record, options)}
    end
  end
end
