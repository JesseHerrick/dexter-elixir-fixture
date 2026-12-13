defprotocol Corpus.Payments.Pricing.Shared.ClaimWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Pricing.Shared.ClaimWriter.Export,
  for: Corpus.Payments.Pricing.Shared.ClaimWriter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Pricing.Shared.ClaimWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Pricing.Shared.ClaimWriter.Export.export(record, options)}
    end
  end
end
