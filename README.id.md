# Database sebuah toko kecil

[English](README.md) · **Bahasa Indonesia**

File-file di balik seri *[PostgreSQL dari Nol](https://raqolbi.my.id/id/notes/postgres-from-scratch/)*: database sebuah toko kecil yang tumbuh dari satu tabel menjadi sejuta pesanan. Serinya berisi tiga puluh bagian, dari `CREATE TABLE` pertama sampai replikasi dan pindah ke versi baru.

## Menjalankannya

Anda butuh [Docker](https://docs.docker.com/get-started/get-docker/).

```sh
git clone https://github.com/raqolbi/postgres-shop.git shop
cd shop
docker compose up -d
docker compose exec db psql -U shop
```

Di prompt `shop=#`, muat produknya:

```text
\i /sql/products.sql
```

| File | Yang dibuat | Sejak bagian |
| --- | --- | --- |
| `sql/products.sql` | satu tabel berisi produk | 2 |
| `sql/shop.sql` | seluruh toko: pelanggan, pesanan, isi pesanan | 6 |
| `sql/million.sql` | toko yang sama dengan sejuta pesanan (sekitar 25 detik) | 15 |

`shop.sql` dan `million.sql` mengosongkan databasenya lebih dulu.

Dua server lain hanya menyala kalau Anda memintanya: `docker compose --profile replica up -d` (bagian 27, siapkan primary-nya dulu) dan `docker compose --profile upgrade up -d` (bagian 28).

`docker compose --profile "*" down -v` menghapus semuanya, termasuk datanya.

Kata sandi di `compose.yaml` hanya untuk latihan: tidak ada port yang terbuka untuk komputer lain.

Setiap bagian seri yang mengubah file punya tag, `part-NN`.

## Lisensi

[MIT](LICENSE)
