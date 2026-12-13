defprotocol Corpus.Dispatch.Payments.OrderFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Payments.OrderFormatter.Export,
  for: Corpus.Dispatch.Payments.OrderFormatter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Payments.OrderFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Payments.OrderFormatter.Export.export(record, options)}
    end
  end
end
