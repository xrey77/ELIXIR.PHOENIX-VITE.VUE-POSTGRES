defmodule ElixirPostgres.Repo.Migrations.CreateProducts do
  use Ecto.Migration

  def change do
    create table(:products) do
      add :category, :string
      add :descriptions, :string
      add :qty, :integer, default: 0
      add :unit, :string
      add :costprice, :decimal, precision: 10, scale: 2, default: 0.0
      add :sellprice, :decimal, precision: 10, scale: 2, default: 0.0
      add :saleprice, :decimal, precision: 10, scale: 2, default: 0.0
      add :productpicture, :string
      add :alertstocks, :integer, default: 0
      add :criticalstocks, :integer, default: 0

      timestamps(type: :utc_datetime)
    end
  end
end
