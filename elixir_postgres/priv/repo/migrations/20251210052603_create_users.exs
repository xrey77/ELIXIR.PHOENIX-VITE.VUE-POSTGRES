defmodule ElixirPostgres.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :firstname, :string
      add :lastname, :string
      add :email, :string
      add :mobile, :string
      add :username, :string
      add :password_hash, :string, null: false
      add :roles, :string, default: "ROLE_USER"
      add :isactivated, :integer, default: 1
      add :isblocked, :integer, default: 0
      add :mailtoken, :integer, default: 0
      add :userpic, :string, default: "pix.png"
      add :secret, :text
      add :qrcodeurl, string

      timestamps(type: :utc_datetime)
    end

    create unique_index(:users, [:username])
    create unique_index(:users, [:email])
  end
end
