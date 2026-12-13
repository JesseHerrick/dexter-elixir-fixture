defprotocol Corpus.Shipping.Payments.Archive.ChargeStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Payments.Archive.ChargeStore.Export,
  for: Corpus.Shipping.Payments.Archive.ChargeStore.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Payments.Archive.ChargeStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Payments.Archive.ChargeStore.Export.export(record, options)}
    end
  end
end
