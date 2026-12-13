defmodule CorpusWeb.Catalog.Sales.Finance.Internal.Regional.Regional.ParcelDecoder.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v148/catalogsalesfinance_parcel_decoder"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("parcel_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["parcel_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
