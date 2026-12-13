defmodule CorpusWeb.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v119/catalogpricingsales_credit_decoder"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("credit_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["credit_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
