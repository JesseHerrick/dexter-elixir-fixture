defprotocol Corpus.Billing.Support.Analytics.CartDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Support.Analytics.CartDecoder.Export,
  for: Corpus.Billing.Support.Analytics.CartDecoder.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Support.Analytics.CartDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Support.Analytics.CartDecoder.Export.export(record, options)}
    end
  end
end
