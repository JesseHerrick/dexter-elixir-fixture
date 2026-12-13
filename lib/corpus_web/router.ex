defmodule CorpusWeb.Router do
  use CorpusWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api" do
    pipe_through :api
    forward "/", Corpus.Web.Router
  end
end
