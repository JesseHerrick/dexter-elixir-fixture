defprotocol Corpus.Pricing.Dispatch.Analytics.OrderResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Dispatch.Analytics.OrderResolver.Export,
  for: Corpus.Pricing.Dispatch.Analytics.OrderResolver.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Dispatch.Analytics.OrderResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Dispatch.Analytics.OrderResolver.Export.export(record, options)}
    end
  end
end
