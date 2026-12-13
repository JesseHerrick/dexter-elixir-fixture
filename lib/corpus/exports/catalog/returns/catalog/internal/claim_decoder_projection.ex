defprotocol Corpus.Catalog.Returns.Catalog.Internal.ClaimDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Catalog.Internal.ClaimDecoder.Export,
  for: Corpus.Catalog.Returns.Catalog.Internal.ClaimDecoder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Catalog.Internal.ClaimDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Catalog.Internal.ClaimDecoder.Export.export(record, options)}
    end
  end
end
