defprotocol Corpus.Finance.Events.OrderFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Events.OrderFormatter.Export,
  for: Corpus.Finance.Events.OrderFormatter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Events.OrderFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Events.OrderFormatter.Export.export(record, options)}
    end
  end
end
