defmodule PengeluaranAppWeb.DashboardLive do
  use PengeluaranAppWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    summary = PengeluaranApp.Finance.get_summary()
    expenses_by_category = PengeluaranApp.Finance.get_expenses_by_category()
    monthly_summary = PengeluaranApp.Finance.get_monthly_summary()

    socket =
      socket
      |> assign(:summary, summary)
      |> assign(:expenses_by_category, expenses_by_category)
      |> assign(:monthly_summary, monthly_summary)
      |> push_event("chart-expenses-by-category", %{
        labels: Enum.map(expenses_by_category, & &1.category_name),
        data: Enum.map(expenses_by_category, & &1.total)
      })
      |> push_event("chart-monthly-summary", %{
        labels: Enum.map(monthly_summary, & &1.month),
        income: Enum.map(monthly_summary, & &1.income),
        expense: Enum.map(monthly_summary, & &1.expense)
      })

    {:ok, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="space-y-8">
        <div class="flex items-center justify-between">
          <h1 class="text-2xl font-bold">Dashboard</h1>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div class="stat bg-base-200 rounded-box p-4">
            <div class="stat-title text-sm opacity-70">Total Pemasukan</div>
            <div class="stat-value text-success text-2xl font-bold">
              Rp. {@summary.income |> format_amount()}
            </div>
          </div>
          <div class="stat bg-base-200 rounded-box p-4">
            <div class="stat-title text-sm opacity-70">Total Pengeluaran</div>
            <div class="stat-value text-error text-2xl font-bold">
              Rp. {@summary.expense |> format_amount()}
            </div>
          </div>
          <div class="stat bg-base-200 rounded-box p-4">
            <div class="stat-title text-sm opacity-70">Saldo</div>
            <div class="stat-value text-2xl font-bold">
              Rp. {@summary.balance |> format_amount()}
            </div>
          </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
          <div class="bg-base-200 rounded-box p-6">
            <h2 class="text-lg font-semibold mb-4">Pengeluaran per Kategori</h2>
            <div class="relative w-full" style="max-height: 300px;">
              <canvas
                id="expenses-pie-chart"
                phx-hook=".ExpensesPieChart"
                data-expenses-by-category={Jason.encode!(@expenses_by_category)}
                class="w-full h-auto"
              ></canvas>
            </div>
          </div>
          <div class="bg-base-200 rounded-box p-6">
            <h2 class="text-lg font-semibold mb-4">Pemasukan vs Pengeluaran Bulanan</h2>
            <div class="relative w-full" style="max-height: 300px;">
              <canvas
                id="monthly-bar-chart"
                phx-hook=".MonthlyBarChart"
                data-monthly-summary={Jason.encode!(@monthly_summary)}
                class="w-full h-auto"
              ></canvas>
            </div>
          </div>
        </div>
      </div>
    </Layouts.app>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".ExpensesPieChart">
      const Chart = window.Chart

      export default {
        mounted() {
          const data = JSON.parse(this.el.dataset.expensesByCategory)

          if (data.length === 0) {
            this.el.parentElement.innerHTML = `<p class="text-sm opacity-60">Belum ada data pengeluaran</p>`
            return
          }

          this.chart = new Chart(this.el, {
            type: "pie",
            data: {
              labels: data.map(d => d.category_name),
              datasets: [{
                data: data.map(d => d.total),
                borderWidth: 1
              }]
            },
            options: {
              responsive: true,
              maintainAspectRatio: true,
              plugins: {
                legend: {
                  position: "bottom",
                  labels: { padding: 16, boxWidth: 12 }
                }
              }
            }
          })
        },
        destroyed() {
          this.chart?.destroy()
        }
      }
    </script>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".MonthlyBarChart">
      const Chart = window.Chart

      export default {
        mounted() {
          const data = JSON.parse(this.el.dataset.monthlySummary)

          if (data.length === 0) {
            this.el.parentElement.innerHTML = `<p class="text-sm opacity-60">Belum ada data transaksi</p>`
            return
          }

          this.chart = new Chart(this.el, {
            type: "bar",
            data: {
              labels: data.map(d => d.month),
              datasets: [
                {
                  label: "Pemasukan",
                  data: data.map(d => d.income),
                  backgroundColor: "oklch(70% 0.14 182.503)",
                  borderRadius: 4
                },
                {
                  label: "Pengeluaran",
                  data: data.map(d => d.expense),
                  backgroundColor: "oklch(58% 0.253 17.585)",
                  borderRadius: 4
                }
              ]
            },
            options: {
              responsive: true,
              maintainAspectRatio: true,
              plugins: {
                legend: {
                  position: "bottom",
                  labels: { padding: 16, boxWidth: 12 }
                }
              },
              scales: {
                y: {
                  beginAtZero: true,
                  ticks: {
                    callback: (value) => "Rp " + value.toLocaleString("id-ID")
                  }
                }
              }
            }
          })
        },
        destroyed() {
          this.chart?.destroy()
        }
      }
    </script>
    """
  end

  defp format_amount(amount) do
    amount
    |> Integer.to_string()
    |> String.replace(~r/(\d)(?=(\d{3})+$)/, "\\1.")
  end
end
