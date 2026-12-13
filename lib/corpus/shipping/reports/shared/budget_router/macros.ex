defmodule Corpus.Shipping.Reports.Shared.BudgetRouter.Tagged do
  defmacro dispatch(event, do: body) do
    quote do
      case unquote(event) do
        {:ok, payload} when is_map(payload) -> unquote(body).(payload)
        {:error, _} = failure -> failure
        other -> {:error, {:unexpected, other}}
      end
    end
  end

  defmacro __using__(opts) do
    tag = Keyword.fetch!(opts, :tag)

    accessors =
      for field <- [
            :batch_hint,
            :quote_hint,
            :record_hint,
            :shipment_hint,
            :receipt_hint,
            :invoice_hint
          ] do
        quote do
          def unquote(:"fetch_#{field}")(record), do: Map.fetch(record, unquote(field))
        end
      end

    quote do
      import Corpus.Shipping.Reports.Shared.BudgetRouter.Tagged, only: [dispatch: 2]
      unquote_splicing(accessors)
      def tagged(value), do: {unquote(tag), value}
      defoverridable tagged: 1
    end
  end
end
