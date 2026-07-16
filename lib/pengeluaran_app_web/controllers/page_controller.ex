defmodule PengeluaranAppWeb.PageController do
  use PengeluaranAppWeb, :controller

  def home(conn, _params) do
    redirect(conn, to: ~p"/transactions")
  end
end
