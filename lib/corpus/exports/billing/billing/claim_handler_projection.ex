defprotocol Corpus.Billing.Billing.ClaimHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Billing.ClaimHandler.Export,
  for: Corpus.Billing.Billing.ClaimHandler.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Billing.ClaimHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Billing.ClaimHandler.Export.export(record, options)}
    end
  end
end
