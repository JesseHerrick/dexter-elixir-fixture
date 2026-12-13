defprotocol Corpus.Dispatch.Billing.ClaimCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Billing.ClaimCache.Export,
  for: Corpus.Dispatch.Billing.ClaimCache.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Billing.ClaimCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Billing.ClaimCache.Export.export(record, options)}
    end
  end
end
