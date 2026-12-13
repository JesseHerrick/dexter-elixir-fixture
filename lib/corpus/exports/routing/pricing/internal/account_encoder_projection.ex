defprotocol Corpus.Routing.Pricing.Internal.AccountEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Pricing.Internal.AccountEncoder.Export,
  for: Corpus.Routing.Pricing.Internal.AccountEncoder.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Pricing.Internal.AccountEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Pricing.Internal.AccountEncoder.Export.export(record, options)}
    end
  end
end
