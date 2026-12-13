defprotocol Corpus.Dispatch.Returns.CreditAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Returns.CreditAdapter.Export,
  for: Corpus.Dispatch.Returns.CreditAdapter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Returns.CreditAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Returns.CreditAdapter.Export.export(record, options)}
    end
  end
end
