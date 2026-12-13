defprotocol Corpus.Payments.Returns.Regional.Shared.OrderHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Returns.Regional.Shared.OrderHandler.Export,
  for: Corpus.Payments.Returns.Regional.Shared.OrderHandler.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Returns.Regional.Shared.OrderHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Returns.Regional.Shared.OrderHandler.Export.export(record, options)}
    end
  end
end
