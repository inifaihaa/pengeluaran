defmodule PengeluaranAppWeb.TransactionController do
  use PengeluaranAppWeb, :controller

  alias PengeluaranApp.Finance
  alias PengeluaranApp.Finance.Transaction

  def index(conn, _params) do
    transactions = Finance.list_transactions()
    render(conn, :index, transactions: transactions)
  end

  def new(conn, _params) do
    changeset = Finance.change_transaction(%Transaction{})
    categories = Finance.list_categories()
    render(conn, :new, changeset: changeset, categories: categories)
  end

  def create(conn, %{"transaction" => transaction_params}) do
    case Finance.create_transaction(transaction_params) do
      {:ok, transaction} ->
        conn
        |> put_flash(:info, "Transaction created successfully.")
        |> redirect(to: ~p"/transactions/#{transaction}")

      {:error, %Ecto.Changeset{} = changeset} ->
        categories = Finance.list_categories()
        render(conn, :new, changeset: changeset, categories: categories)
    end
  end

  def show(conn, %{"id" => id}) do
    transaction = Finance.get_transaction!(id)
    render(conn, :show, transaction: transaction)
  end

  def edit(conn, %{"id" => id}) do
    transaction = Finance.get_transaction!(id)
    changeset = Finance.change_transaction(transaction)
    categories = Finance.list_categories()
    render(conn, :edit, transaction: transaction, changeset: changeset, categories: categories)
  end

  def update(conn, %{"id" => id, "transaction" => transaction_params}) do
    transaction = Finance.get_transaction!(id)

    case Finance.update_transaction(transaction, transaction_params) do
      {:ok, transaction} ->
        conn
        |> put_flash(:info, "Transaction updated successfully.")
        |> redirect(to: ~p"/transactions/#{transaction}")

      {:error, %Ecto.Changeset{} = changeset} ->
        categories = Finance.list_categories()

        render(conn, :edit,
          transaction: transaction,
          changeset: changeset,
          categories: categories
        )
    end
  end

  def delete(conn, %{"id" => id}) do
    transaction = Finance.get_transaction!(id)
    {:ok, _transaction} = Finance.delete_transaction(transaction)

    conn
    |> put_flash(:info, "Transaction deleted successfully.")
    |> redirect(to: ~p"/transactions")
  end
end
