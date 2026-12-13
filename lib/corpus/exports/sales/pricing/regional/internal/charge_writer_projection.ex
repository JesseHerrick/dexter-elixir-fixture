defprotocol Corpus.Sales.Pricing.Regional.Internal.ChargeWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Pricing.Regional.Internal.ChargeWriter.Export,
  for: Corpus.Sales.Pricing.Regional.Internal.ChargeWriter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Pricing.Regional.Internal.ChargeWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Pricing.Regional.Internal.ChargeWriter.Export.export(record, options)}
    end
  end
end
