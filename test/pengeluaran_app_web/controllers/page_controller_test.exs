defmodule PengeluaranAppWeb.PageControllerTest do
  use PengeluaranAppWeb.ConnCase

  test "GET / redirects to transactions", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert redirected_to(conn) == ~p"/transactions"
  end
end
