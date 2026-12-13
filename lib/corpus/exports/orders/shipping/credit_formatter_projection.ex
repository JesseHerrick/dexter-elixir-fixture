defprotocol Corpus.Orders.Shipping.CreditFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Shipping.CreditFormatter.Export,
  for: Corpus.Orders.Shipping.CreditFormatter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Shipping.CreditFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Shipping.CreditFormatter.Export.export(record, options)}
    end
  end
end
