# PengeluaranApp

Aplikasi pencatatan pengeluaran dan pemasukan keuangan pribadi berbasis Phoenix.

## Fitur

- **Kategori** — Kelola kategori transaksi (Makanan, Transport, Belanja, dll)
- **Transaksi** — Catat pemasukan dan pengeluaran dengan jumlah, tanggal, deskripsi, dan kategori

## Cara menjalankan

```bash
mix setup
mix phx.server
```

Buka [`localhost:4000`](http://localhost:4000) di browser.

## Seed data

```bash
mix run priv/repo/seeds.exs
```

## Routes

| Method | Path | Keterangan |
|--------|------|------------|
| GET | `/` | Redirect ke /transactions |
| GET | `/categories` | Daftar kategori |
| GET | `/categories/new` | Form kategori baru |
| POST | `/categories` | Simpan kategori baru |
| GET | `/categories/:id` | Detail kategori |
| GET | `/categories/:id/edit` | Edit kategori |
| PUT | `/categories/:id` | Update kategori |
| DELETE | `/categories/:id` | Hapus kategori |
| GET | `/transactions` | Daftar transaksi |
| GET | `/transactions/new` | Form transaksi baru |
| POST | `/transactions` | Simpan transaksi baru |
| GET | `/transactions/:id` | Detail transaksi |
| GET | `/transactions/:id/edit` | Edit transaksi |
| PUT | `/transactions/:id` | Update transaksi |
| DELETE | `/transactions/:id` | Hapus transaksi |
