defmodule ElixirPostgresWeb.RegisterController do
  use ElixirPostgresWeb, :controller
  alias ElixirPostgres.Accounts

  def signup_api(conn, register_params) do

      email = register_params["email"]
      username = register_params["username"]

      # VALIDATE EMAIL IF EXISTING
      query1 = "SELECT COUNT(*) as count FROM users WHERE email = $1"
      params1 = [email]
      case ElixirPostgres.Repo.query(query1, params1) do
            {:ok, %{rows: [[count]]}} ->
                  if count > 0 do
                        response = %{message: "Email Address is already taken."}
                        conn |> put_status(:ok) |> json(response)
                  end
            {:error, reason} ->
                  response = %{ message: "An error occurred: #{inspect reason}" }
                  conn |> put_status(:conflict) |> json(response)
            end

            # VALIDATE USERNAME IF EXISTING
            query2 = "SELECT COUNT(*) as count FROM users WHERE username = $1"
            params2 = [username]
            case ElixirPostgres.Repo.query(query2, params2) do
                  {:ok, %{rows: [[count]]}} ->
                  if count > 0 do
                        response = %{message: "Username is already taken."}
                        conn |> put_status(:ok) |> json(response)
                  end
            {:error, reason} ->
                  response = %{ message: "An error occurred: #{inspect reason}" }
                  conn |> put_status(:conflict) |> json(response)
            end

            # IF EMAIL AND USERNAME IS AVAILABLE EXECUTE INSERT
            case Accounts.register_user(register_params) do
            {:ok, _user} ->
                  response = %{
                  message: "Registration Successful, please login now."}
                  conn |> put_status(:created) |> json(response)

            {:error, changeset} when is_struct(changeset, Ecto.Changeset) ->
                  errors = %{errors: Ecto.Changeset.traverse_errors(changeset, & &1.message)}
                  conn |> put_status(:unprocessable_entity) |> json(errors)

            {:error, reason} ->
                  response = %{message: "An unexpected error occurred: #{inspect reason}"}
                  conn |> put_status(:internal_server_error) |> json(response)
            end

    end
end
