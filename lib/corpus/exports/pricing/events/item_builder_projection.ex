defprotocol Corpus.Pricing.Events.ItemBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Events.ItemBuilder.Export, for: Corpus.Pricing.Events.ItemBuilder.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Events.ItemBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Events.ItemBuilder.Export.export(record, options)}
    end
  end
end
