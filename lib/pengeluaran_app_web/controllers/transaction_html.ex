defmodule PengeluaranAppWeb.TransactionHTML do
  use PengeluaranAppWeb, :html

  embed_templates "transaction_html/*"

  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :categories, :list, default: []
  attr :return_to, :string, default: nil

  def transaction_form(assigns)
end
