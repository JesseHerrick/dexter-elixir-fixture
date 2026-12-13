defprotocol Corpus.Pricing.Reports.CartFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Reports.CartFormatter.Export,
  for: Corpus.Pricing.Reports.CartFormatter.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Reports.CartFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Reports.CartFormatter.Export.export(record, options)}
    end
  end
end
