defprotocol Corpus.Orders.Reports.Operations.AddressFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Reports.Operations.AddressFormatter.Export,
  for: Corpus.Orders.Reports.Operations.AddressFormatter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Reports.Operations.AddressFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Reports.Operations.AddressFormatter.Export.export(record, options)}
    end
  end
end
