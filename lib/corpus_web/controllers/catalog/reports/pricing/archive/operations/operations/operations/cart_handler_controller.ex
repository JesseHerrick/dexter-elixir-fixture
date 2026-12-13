defmodule CorpusWeb.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Controller do
  use CorpusWeb, :controller

  alias Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Context

  def show(conn, %{"key" => key}) do
    case Context.lookup(key) do
      {:ok, %{id: id}} -> json(conn, %{id: id, key: key})
      _ -> conn |> put_status(:not_found) |> json(%{error: "missing cart_key"})
    end
  end

  def create(conn, attrs) do
    case Context.submit(attrs) do
      {:ok, {_tag, %{id: id}}} ->
        conn |> put_status(:created) |> json(%{id: id})

      {:error, _} ->
        conn |> put_status(:unprocessable_entity) |> json(%{error: "invalid cart_key"})
    end
  end
end
