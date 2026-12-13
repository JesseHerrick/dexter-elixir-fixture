defprotocol Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Export,
  for: Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Pricing.Archive.Operations.ClaimHandler.Export.export(record, options)}
    end
  end
end
