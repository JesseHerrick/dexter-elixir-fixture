defprotocol Corpus.Pricing.Dispatch.Operations.CreditClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Dispatch.Operations.CreditClient.Export,
  for: Corpus.Pricing.Dispatch.Operations.CreditClient.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Dispatch.Operations.CreditClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Dispatch.Operations.CreditClient.Export.export(record, options)}
    end
  end
end
