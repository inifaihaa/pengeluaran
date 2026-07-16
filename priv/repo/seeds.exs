# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     PengeluaranApp.Repo.insert!(%PengeluaranApp.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias PengeluaranApp.Finance

categories = ["Makanan", "Transport", "Belanja", "Hiburan", "Tagihan", "Gaji", "Lainnya"]

for name <- categories do
  Finance.create_category(%{name: name})
end

IO.puts("Seeded #{length(categories)} categories.")
