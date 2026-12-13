defprotocol Corpus.Shipping.Shipping.CreditReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Shipping.CreditReader.Export,
  for: Corpus.Shipping.Shipping.CreditReader.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Shipping.CreditReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Shipping.CreditReader.Export.export(record, options)}
    end
  end
end
