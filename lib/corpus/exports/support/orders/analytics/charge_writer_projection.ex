defprotocol Corpus.Support.Orders.Analytics.ChargeWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Orders.Analytics.ChargeWriter.Export,
  for: Corpus.Support.Orders.Analytics.ChargeWriter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Orders.Analytics.ChargeWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Orders.Analytics.ChargeWriter.Export.export(record, options)}
    end
  end
end
