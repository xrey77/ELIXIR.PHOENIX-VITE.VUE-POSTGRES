defmodule ElixirPostgres.Repo do
  use Ecto.Repo,
    otp_app: :elixir_postgres,
    adapter: Ecto.Adapters.Postgres
end
