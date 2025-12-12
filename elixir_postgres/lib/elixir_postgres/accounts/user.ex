defmodule ElixirPostgres.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset
  # import Bcrypt

  schema "users" do
    field :firstname, :string
    field :lastname, :string
    field :email, :string
    field :mobile, :string
    field :username, :string
    field :password_hash, :string
    # field :roles, :string
    # field :isactivated, :integer
    # field :isblocked, :integer
    # field :mailtoken, :integer
    field :userpic, :string
    field :secret, :string
    field :qrcodeurl, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:firstname, :lastname, :email, :mobile, :username, :password_hash])
    # ... other validations
    |> unique_constraint(:email)
    |> unique_constraint(:username)
    # |> put_assoc(:roles, ["ROLE_USER"]) # Better way to manage roles
    |> hash_password() # A private function using Bcrypt
    # |> cast(attrs, [:firstname, :lastname, :email, :mobile, :username, :password, :roles, :isactivated, :isblocked, :mailtoken, :userpic, :secret, :qrcodeurl])
    # |> validate_required([:firstname, :lastname, :email, :mobile, :username, :password, :roles, :isactivated, :isblocked, :mailtoken, :userpic, :secret, :qrcodeurl])
  end

  defp hash_password(changeset) do
    # your existing hash_password implementation using Bcrypt
    # e.g.,
    case fetch_change(changeset, :password_hash) do
      {:ok, password_hash} ->
        put_change(changeset, :password_hash, Bcrypt.hash_pwd_salt(password_hash))
      :error ->
        changeset
    end
    #
  end

end
