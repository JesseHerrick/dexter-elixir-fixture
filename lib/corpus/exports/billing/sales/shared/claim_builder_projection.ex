defprotocol Corpus.Billing.Sales.Shared.ClaimBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Sales.Shared.ClaimBuilder.Export,
  for: Corpus.Billing.Sales.Shared.ClaimBuilder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Sales.Shared.ClaimBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Sales.Shared.ClaimBuilder.Export.export(record, options)}
    end
  end
end
