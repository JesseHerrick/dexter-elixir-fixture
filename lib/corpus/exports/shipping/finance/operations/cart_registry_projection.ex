defprotocol Corpus.Shipping.Finance.Operations.CartRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Finance.Operations.CartRegistry.Export,
  for: Corpus.Shipping.Finance.Operations.CartRegistry.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Finance.Operations.CartRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Finance.Operations.CartRegistry.Export.export(record, options)}
    end
  end
end
