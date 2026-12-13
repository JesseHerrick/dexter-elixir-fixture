defprotocol Corpus.Shipping.Pricing.Internal.ChargeFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Pricing.Internal.ChargeFilter.Export,
  for: Corpus.Shipping.Pricing.Internal.ChargeFilter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Pricing.Internal.ChargeFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Pricing.Internal.ChargeFilter.Export.export(record, options)}
    end
  end
end
