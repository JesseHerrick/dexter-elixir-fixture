defprotocol Corpus.Sales.Shipping.ItemReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Shipping.ItemReader.Export, for: Corpus.Sales.Shipping.ItemReader.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Shipping.ItemReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Shipping.ItemReader.Export.export(record, options)}
    end
  end
end
