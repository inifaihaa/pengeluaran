defmodule PengeluaranApp.Repo do
  use Ecto.Repo,
    otp_app: :pengeluaran_app,
    adapter: Ecto.Adapters.Postgres
end
