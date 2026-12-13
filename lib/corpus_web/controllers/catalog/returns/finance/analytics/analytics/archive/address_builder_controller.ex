defmodule CorpusWeb.Catalog.Returns.Finance.Analytics.Analytics.Archive.AddressBuilder.Controller do
  use CorpusWeb, :controller
  alias Corpus.Catalog.Returns.Finance.Analytics.Analytics.Archive.AddressBuilder.Context

  def show(conn, %{"key" => key}) do
    case Context.lookup(key) do
      {:ok, %{id: id}} -> json(conn, %{id: id, key: key})
      _ -> conn |> put_status(:not_found) |> json(%{error: "missing address_key"})
    end
  end

  def create(conn, attrs) do
    case Context.submit(attrs) do
      {:ok, {_tag, %{id: id}}} ->
        conn |> put_status(:created) |> json(%{id: id})

      {:error, _} ->
        conn |> put_status(:unprocessable_entity) |> json(%{error: "invalid address_key"})
    end
  end
end
