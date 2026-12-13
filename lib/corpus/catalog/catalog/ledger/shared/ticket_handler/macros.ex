defmodule Corpus.Catalog.Catalog.Ledger.Shared.TicketHandler.Tagged do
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
            :shipment_hint,
            :record_hint,
            :order_hint,
            :ticket_hint,
            :batch_hint,
            :cart_hint
          ] do
        quote do
          def unquote(:"fetch_#{field}")(record), do: Map.fetch(record, unquote(field))
        end
      end

    quote do
      import Corpus.Catalog.Catalog.Ledger.Shared.TicketHandler.Tagged, only: [dispatch: 2]
      unquote_splicing(accessors)
      def tagged(value), do: {unquote(tag), value}
      defoverridable tagged: 1
    end
  end
end
