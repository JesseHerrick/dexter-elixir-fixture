defprotocol Corpus.Payments.Events.AccountReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Events.AccountReader.Export,
  for: Corpus.Payments.Events.AccountReader.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Events.AccountReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Events.AccountReader.Export.export(record, options)}
    end
  end
end
