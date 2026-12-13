defprotocol Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Export,
  for: Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Export.export(record, options)}
    end
  end
end
