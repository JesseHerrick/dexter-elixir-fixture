defprotocol Corpus.Catalog.Support.Routing.Internal.CartReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Routing.Internal.CartReader.Export,
  for: Corpus.Catalog.Support.Routing.Internal.CartReader.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Routing.Internal.CartReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Routing.Internal.CartReader.Export.export(record, options)}
    end
  end
end
