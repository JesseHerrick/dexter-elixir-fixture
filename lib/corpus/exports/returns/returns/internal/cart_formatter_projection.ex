defprotocol Corpus.Returns.Returns.Internal.CartFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Returns.Internal.CartFormatter.Export,
  for: Corpus.Returns.Returns.Internal.CartFormatter.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Returns.Internal.CartFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Returns.Internal.CartFormatter.Export.export(record, options)}
    end
  end
end
