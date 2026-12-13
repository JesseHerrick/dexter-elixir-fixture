defprotocol Corpus.Shipping.Payments.CartWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Payments.CartWriter.Export,
  for: Corpus.Shipping.Payments.CartWriter.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Payments.CartWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Payments.CartWriter.Export.export(record, options)}
    end
  end
end
