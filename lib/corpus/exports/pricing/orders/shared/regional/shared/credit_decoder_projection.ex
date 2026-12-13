defprotocol Corpus.Pricing.Orders.Shared.Regional.Shared.CreditDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Orders.Shared.Regional.Shared.CreditDecoder.Export,
  for: Corpus.Pricing.Orders.Shared.Regional.Shared.CreditDecoder.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Orders.Shared.Regional.Shared.CreditDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Pricing.Orders.Shared.Regional.Shared.CreditDecoder.Export.export(record, options)}
    end
  end
end
