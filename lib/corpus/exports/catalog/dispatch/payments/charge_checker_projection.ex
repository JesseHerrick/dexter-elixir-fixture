defprotocol Corpus.Catalog.Dispatch.Payments.ChargeChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Payments.ChargeChecker.Export,
  for: Corpus.Catalog.Dispatch.Payments.ChargeChecker.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Payments.ChargeChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Payments.ChargeChecker.Export.export(record, options)}
    end
  end
end
