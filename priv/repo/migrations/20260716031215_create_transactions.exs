defmodule PengeluaranApp.Repo.Migrations.CreateTransactions do
  use Ecto.Migration

  def change do
    create table(:transactions, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :amount, :integer
      add :type, :string
      add :description, :string
      add :date, :date
      add :category_id, references(:categories, type: :binary_id)

      timestamps(type: :utc_datetime)
    end

    create index(:transactions, [:category_id])
  end
end
