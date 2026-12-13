defprotocol Corpus.Shipping.Orders.Archive.Shared.EntryFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Orders.Archive.Shared.EntryFilter.Export,
  for: Corpus.Shipping.Orders.Archive.Shared.EntryFilter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Orders.Archive.Shared.EntryFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Orders.Archive.Shared.EntryFilter.Export.export(record, options)}
    end
  end
end
