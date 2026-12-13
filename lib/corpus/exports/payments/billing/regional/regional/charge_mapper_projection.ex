defprotocol Corpus.Payments.Billing.Regional.Regional.ChargeMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Billing.Regional.Regional.ChargeMapper.Export,
  for: Corpus.Payments.Billing.Regional.Regional.ChargeMapper.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Billing.Regional.Regional.ChargeMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Billing.Regional.Regional.ChargeMapper.Export.export(record, options)}
    end
  end
end
