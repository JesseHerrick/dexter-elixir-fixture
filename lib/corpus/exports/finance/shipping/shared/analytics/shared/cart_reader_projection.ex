defprotocol Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Export,
  for: Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Export.export(record, options)}
    end
  end
end
