defmodule CorpusWeb.Catalog.RecordIsolationTest do
  use CorpusWeb.ConnCase, async: true

  test "the same external key can identify a cart and a ticket independently", %{conn: conn} do
    key = "shared-#{System.unique_integer([:positive])}"
    cart = "/api/v0/catalog_cart_writer"
    ticket = "/api/v0/catalog_ticket_reader"

    assert %{"id" => cart_id} = conn |> post(cart, %{"cart_key" => key}) |> json_response(201)
    assert %{"error" => _} = conn |> get(ticket <> "/" <> key) |> json_response(404)

    assert %{"id" => ticket_id} =
             conn |> post(ticket, %{"ticket_key" => key}) |> json_response(201)

    refute ticket_id == cart_id
    assert %{"id" => ^cart_id} = conn |> get(cart <> "/" <> key) |> json_response(200)
  end
end
