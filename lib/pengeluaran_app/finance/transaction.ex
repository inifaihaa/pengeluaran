defmodule PengeluaranApp.Finance.Transaction do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "transactions" do
    field :amount, :integer
    field :type, :string
    field :description, :string
    field :date, :date
    belongs_to :category, PengeluaranApp.Finance.Category

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(transaction, attrs) do
    transaction
    |> cast(attrs, [:amount, :type, :description, :date, :category_id])
    |> validate_required([:amount, :type, :description, :date, :category_id])
  end
end
