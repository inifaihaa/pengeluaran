defmodule PengeluaranApp.Finance do
  @moduledoc """
  The Finance context.
  """

  import Ecto.Query, warn: false
  alias PengeluaranApp.Repo

  alias PengeluaranApp.Finance.Category
  alias PengeluaranApp.Finance.Transaction

  @doc """
  Returns the list of categories.

  ## Examples

      iex> list_categories()
      [%Category{}, ...]

  """
  def list_categories do
    Repo.all(Category)
  end

  @doc """
  Gets a single category.

  Raises `Ecto.NoResultsError` if the Category does not exist.

  ## Examples

      iex> get_category!(123)
      %Category{}

      iex> get_category!(456)
      ** (Ecto.NoResultsError)

  """
  def get_category!(id), do: Repo.get!(Category, id)

  @doc """
  Creates a category.

  ## Examples

      iex> create_category(%{field: value})
      {:ok, %Category{}}

      iex> create_category(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_category(attrs) do
    %Category{}
    |> Category.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a category.

  ## Examples

      iex> update_category(category, %{field: new_value})
      {:ok, %Category{}}

      iex> update_category(category, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_category(%Category{} = category, attrs) do
    category
    |> Category.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a category.

  ## Examples

      iex> delete_category(category)
      {:ok, %Category{}}

      iex> delete_category(category)
      {:error, %Ecto.Changeset{}}

  """
  def delete_category(%Category{} = category) do
    Repo.delete(category)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking category changes.

  ## Examples

      iex> change_category(category)
      %Ecto.Changeset{data: %Category{}}

  """
  def change_category(%Category{} = category, attrs \\ %{}) do
    Category.changeset(category, attrs)
  end

  @doc """
  Returns the list of transactions.

  ## Examples

      iex> list_transactions()
      [%Transaction{}, ...]

  """
  def list_transactions do
    Repo.all(Transaction) |> Repo.preload(:category)
  end

  @doc """
  Gets a single transaction.

  Raises `Ecto.NoResultsError` if the Transaction does not exist.

  ## Examples

      iex> get_transaction!(123)
      %Transaction{}

      iex> get_transaction!(456)
      ** (Ecto.NoResultsError)

  """
  def get_transaction!(id), do: Repo.get!(Transaction, id) |> Repo.preload(:category)

  @doc """
  Creates a transaction.

  ## Examples

      iex> create_transaction(%{field: value})
      {:ok, %Transaction{}}

      iex> create_transaction(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_transaction(attrs) do
    %Transaction{}
    |> Transaction.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a transaction.

  ## Examples

      iex> update_transaction(transaction, %{field: new_value})
      {:ok, %Transaction{}}

      iex> update_transaction(transaction, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_transaction(%Transaction{} = transaction, attrs) do
    transaction
    |> Transaction.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a transaction.

  ## Examples

      iex> delete_transaction(transaction)
      {:ok, %Transaction{}}

      iex> delete_transaction(transaction)
      {:error, %Ecto.Changeset{}}

  """
  def delete_transaction(%Transaction{} = transaction) do
    Repo.delete(transaction)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking transaction changes.

  ## Examples

      iex> change_transaction(transaction)
      %Ecto.Changeset{data: %Transaction{}}

  """
  def change_transaction(%Transaction{} = transaction, attrs \\ %{}) do
    Transaction.changeset(transaction, attrs)
  end

  @doc """
  Returns dashboard summary: total income, total expense, and balance.
  """
  def get_summary do
    income =
      Repo.one(
        from t in Transaction,
          where: t.type == "income",
          select: fragment("COALESCE(?, 0)", sum(t.amount))
      )

    expense =
      Repo.one(
        from t in Transaction,
          where: t.type == "expense",
          select: fragment("COALESCE(?, 0)", sum(t.amount))
      )

    %{income: income, expense: expense, balance: income - expense}
  end

  @doc """
  Returns expenses grouped by category for the pie chart.
  """
  def get_expenses_by_category do
    Repo.all(
      from t in Transaction,
        join: c in assoc(t, :category),
        where: t.type == "expense",
        group_by: c.id,
        select: %{category_name: c.name, total: fragment("COALESCE(?, 0)", sum(t.amount))}
    )
  end

  @doc """
  Returns monthly income and expense totals for the bar chart.
  """
  def get_monthly_summary do
    Repo.all(
      from t in Transaction,
        group_by: fragment("to_char(?, 'YYYY-MM')", t.date),
        order_by: fragment("to_char(?, 'YYYY-MM')", t.date),
        select: %{
          month: fragment("to_char(?, 'YYYY-MM')", t.date),
          income:
            fragment(
              "COALESCE(sum(?) FILTER (WHERE ? = ?), 0)",
              t.amount,
              t.type,
              "income"
            ),
          expense:
            fragment(
              "COALESCE(sum(?) FILTER (WHERE ? = ?), 0)",
              t.amount,
              t.type,
              "expense"
            )
        }
    )
  end
end
