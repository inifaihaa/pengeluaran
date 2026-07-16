defmodule PengeluaranApp.FinanceFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `PengeluaranApp.Finance` context.
  """

  @doc """
  Generate a category.
  """
  def category_fixture(attrs \\ %{}) do
    {:ok, category} =
      attrs
      |> Enum.into(%{
        name: "some name"
      })
      |> PengeluaranApp.Finance.create_category()

    category
  end

  def transaction_fixture(attrs \\ %{}) do
    {:ok, transaction} =
      attrs
      |> Enum.into(%{
        amount: 50000,
        type: "expense",
        description: "some description",
        date: ~D[2026-07-16],
        category_id: category_fixture().id
      })
      |> PengeluaranApp.Finance.create_transaction()

    PengeluaranApp.Repo.preload(transaction, :category)
  end
end
