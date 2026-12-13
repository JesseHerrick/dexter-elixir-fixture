defprotocol Corpus.Reports.Billing.Operations.AddressRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Billing.Operations.AddressRegistry.Export,
  for: Corpus.Reports.Billing.Operations.AddressRegistry.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Billing.Operations.AddressRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Billing.Operations.AddressRegistry.Export.export(record, options)}
    end
  end
end
