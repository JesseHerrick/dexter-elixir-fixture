defprotocol Corpus.Payments.Shipping.Regional.Archive.OrderBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Shipping.Regional.Archive.OrderBuilder.Export,
  for: Corpus.Payments.Shipping.Regional.Archive.OrderBuilder.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Shipping.Regional.Archive.OrderBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Shipping.Regional.Archive.OrderBuilder.Export.export(record, options)}
    end
  end
end
