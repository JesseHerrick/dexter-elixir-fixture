defprotocol Corpus.Reports.Pricing.CartMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Pricing.CartMapper.Export, for: Corpus.Reports.Pricing.CartMapper.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Pricing.CartMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Pricing.CartMapper.Export.export(record, options)}
    end
  end
end
