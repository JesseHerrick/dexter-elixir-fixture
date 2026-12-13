defprotocol Corpus.Returns.Shipping.ItemFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Shipping.ItemFilter.Export,
  for: Corpus.Returns.Shipping.ItemFilter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Shipping.ItemFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Shipping.ItemFilter.Export.export(record, options)}
    end
  end
end
