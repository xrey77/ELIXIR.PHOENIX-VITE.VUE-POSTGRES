defmodule ElixirPostgresWeb.UpdateprofileController do
  use ElixirPostgresWeb, :controller

  def updateProfile_api(conn,  %{"id" => id} = params) do
    idno = String.to_integer(id)

    query = "SELECT id, firstname, lastname, mobile FROM users WHERE id = $1"
    params1 = [idno]
    case ElixirPostgres.Repo.query(query, params1) do
      {:ok, result} ->

          if Enum.any?(result.rows) do

            first_row = Enum.at(result.rows, 0)
            columns = result.columns
            user_map = Enum.zip(columns, first_row) |> Enum.into(%{})

            id_value = user_map["id"]
            IO.puts(id_value)
            firstname_param = params["firstname"]
            lastname_param = params["lastname"]
            mobile_param = params["mobile"]

            sql = "UPDATE users SET firstname = $1, lastname = $2, mobile = $3 WHERE id = $4"
            params2 = [firstname_param, lastname_param, mobile_param, idno]
            case ElixirPostgres.Repo.query(sql, params2) do
              {:ok, _result} ->

                    response = %{ message: "You have updated your profile successfully." }
                    conn |> put_status(:ok) |> json(response)

              {:error, reason} ->

                    response = %{ message: reason }
                    conn |> put_status(:conflict) |> json(response)
            end

          else
            response = %{ message: "User not found." }
            conn |> put_status(:not_found) |> json(response)
          end

      {:error, reason} ->

        response = %{ message: reason }
        conn |> put_status(:conflict) |> json(response)

    end

  end
end
