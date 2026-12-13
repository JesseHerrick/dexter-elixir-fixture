defprotocol Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.Export,
  for: Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.Export.export(
         record,
         options
       )}
    end
  end
end
