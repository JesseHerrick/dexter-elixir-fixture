defprotocol Corpus.Catalog.Returns.Routing.ClaimHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Routing.ClaimHandler.Export,
  for: Corpus.Catalog.Returns.Routing.ClaimHandler.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Routing.ClaimHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Routing.ClaimHandler.Export.export(record, options)}
    end
  end
end
