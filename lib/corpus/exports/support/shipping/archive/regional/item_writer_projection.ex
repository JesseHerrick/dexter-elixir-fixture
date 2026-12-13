defprotocol Corpus.Support.Shipping.Archive.Regional.ItemWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Shipping.Archive.Regional.ItemWriter.Export,
  for: Corpus.Support.Shipping.Archive.Regional.ItemWriter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Shipping.Archive.Regional.ItemWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Shipping.Archive.Regional.ItemWriter.Export.export(record, options)}
    end
  end
end
