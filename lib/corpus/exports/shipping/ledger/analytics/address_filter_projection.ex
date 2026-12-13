defprotocol Corpus.Shipping.Ledger.Analytics.AddressFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Ledger.Analytics.AddressFilter.Export,
  for: Corpus.Shipping.Ledger.Analytics.AddressFilter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Ledger.Analytics.AddressFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Ledger.Analytics.AddressFilter.Export.export(record, options)}
    end
  end
end
