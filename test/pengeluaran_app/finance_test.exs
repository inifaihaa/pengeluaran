defmodule PengeluaranApp.FinanceTest do
  use PengeluaranApp.DataCase

  alias PengeluaranApp.Finance

  describe "categories" do
    alias PengeluaranApp.Finance.Category

    import PengeluaranApp.FinanceFixtures

    @invalid_attrs %{name: nil}

    test "list_categories/0 returns all categories" do
      category = category_fixture()
      assert Finance.list_categories() == [category]
    end

    test "get_category!/1 returns the category with given id" do
      category = category_fixture()
      assert Finance.get_category!(category.id) == category
    end

    test "create_category/1 with valid data creates a category" do
      valid_attrs = %{name: "some name"}

      assert {:ok, %Category{} = category} = Finance.create_category(valid_attrs)
      assert category.name == "some name"
    end

    test "create_category/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Finance.create_category(@invalid_attrs)
    end

    test "update_category/2 with valid data updates the category" do
      category = category_fixture()
      update_attrs = %{name: "some updated name"}

      assert {:ok, %Category{} = category} = Finance.update_category(category, update_attrs)
      assert category.name == "some updated name"
    end

    test "update_category/2 with invalid data returns error changeset" do
      category = category_fixture()
      assert {:error, %Ecto.Changeset{}} = Finance.update_category(category, @invalid_attrs)
      assert category == Finance.get_category!(category.id)
    end

    test "delete_category/1 deletes the category" do
      category = category_fixture()
      assert {:ok, %Category{}} = Finance.delete_category(category)
      assert_raise Ecto.NoResultsError, fn -> Finance.get_category!(category.id) end
    end

    test "change_category/1 returns a category changeset" do
      category = category_fixture()
      assert %Ecto.Changeset{} = Finance.change_category(category)
    end
  end

  describe "transactions" do
    alias PengeluaranApp.Finance.Transaction

    import PengeluaranApp.FinanceFixtures

    @invalid_attrs %{amount: nil, type: nil, description: nil, date: nil, category_id: nil}

    test "list_transactions/0 returns all transactions" do
      transaction = transaction_fixture()
      assert [result] = Finance.list_transactions()
      assert result.id == transaction.id
      assert result.category.id == transaction.category.id
    end

    test "get_transaction!/1 returns the transaction with given id" do
      transaction = transaction_fixture()
      result = Finance.get_transaction!(transaction.id)
      assert result.id == transaction.id
      assert result.category.id == transaction.category.id
    end

    test "create_transaction/1 with valid data creates a transaction" do
      category = category_fixture()

      valid_attrs = %{
        amount: 25000,
        type: "income",
        description: "some description",
        date: ~D[2026-07-16],
        category_id: category.id
      }

      assert {:ok, %Transaction{} = transaction} = Finance.create_transaction(valid_attrs)
      assert transaction.amount == 25000
      assert transaction.type == "income"
    end

    test "create_transaction/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Finance.create_transaction(@invalid_attrs)
    end

    test "update_transaction/2 with valid data updates the transaction" do
      transaction = transaction_fixture()
      update_attrs = %{amount: 75000}

      assert {:ok, %Transaction{} = transaction} =
               Finance.update_transaction(transaction, update_attrs)

      assert transaction.amount == 75000
    end

    test "update_transaction/2 with invalid data returns error changeset" do
      transaction = transaction_fixture()
      assert {:error, %Ecto.Changeset{}} = Finance.update_transaction(transaction, @invalid_attrs)
      assert transaction.id == Finance.get_transaction!(transaction.id).id
    end

    test "delete_transaction/1 deletes the transaction" do
      transaction = transaction_fixture()
      assert {:ok, %Transaction{}} = Finance.delete_transaction(transaction)
      assert_raise Ecto.NoResultsError, fn -> Finance.get_transaction!(transaction.id) end
    end

    test "change_transaction/1 returns a transaction changeset" do
      transaction = transaction_fixture()
      assert %Ecto.Changeset{} = Finance.change_transaction(transaction)
    end
  end
end
