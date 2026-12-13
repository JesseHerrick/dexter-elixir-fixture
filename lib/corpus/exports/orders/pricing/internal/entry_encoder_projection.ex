defprotocol Corpus.Orders.Pricing.Internal.EntryEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Pricing.Internal.EntryEncoder.Export,
  for: Corpus.Orders.Pricing.Internal.EntryEncoder.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Pricing.Internal.EntryEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Pricing.Internal.EntryEncoder.Export.export(record, options)}
    end
  end
end
