defprotocol Corpus.Routing.Dispatch.CreditPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Dispatch.CreditPlanner.Export,
  for: Corpus.Routing.Dispatch.CreditPlanner.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Dispatch.CreditPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Dispatch.CreditPlanner.Export.export(record, options)}
    end
  end
end
