defprotocol Corpus.Shipping.Dispatch.Analytics.AddressResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Dispatch.Analytics.AddressResolver.Export,
  for: Corpus.Shipping.Dispatch.Analytics.AddressResolver.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Dispatch.Analytics.AddressResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Dispatch.Analytics.AddressResolver.Export.export(record, options)}
    end
  end
end
