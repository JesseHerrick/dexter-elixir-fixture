defprotocol Corpus.Dispatch.Billing.Internal.ChargeEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Billing.Internal.ChargeEncoder.Export,
  for: Corpus.Dispatch.Billing.Internal.ChargeEncoder.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Billing.Internal.ChargeEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Billing.Internal.ChargeEncoder.Export.export(record, options)}
    end
  end
end
