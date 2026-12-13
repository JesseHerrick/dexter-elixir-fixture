defprotocol Corpus.Payments.Dispatch.Operations.Analytics.CartMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Dispatch.Operations.Analytics.CartMapper.Export,
  for: Corpus.Payments.Dispatch.Operations.Analytics.CartMapper.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Dispatch.Operations.Analytics.CartMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Dispatch.Operations.Analytics.CartMapper.Export.export(record, options)}
    end
  end
end
