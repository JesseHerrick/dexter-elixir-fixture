defprotocol Corpus.Dispatch.Billing.Operations.Internal.AddressDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Billing.Operations.Internal.AddressDecoder.Export,
  for: Corpus.Dispatch.Billing.Operations.Internal.AddressDecoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Billing.Operations.Internal.AddressDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Dispatch.Billing.Operations.Internal.AddressDecoder.Export.export(record, options)}
    end
  end
end
