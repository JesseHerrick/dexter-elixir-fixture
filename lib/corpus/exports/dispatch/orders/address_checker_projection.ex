defprotocol Corpus.Dispatch.Orders.AddressChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Orders.AddressChecker.Export,
  for: Corpus.Dispatch.Orders.AddressChecker.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Orders.AddressChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Orders.AddressChecker.Export.export(record, options)}
    end
  end
end
