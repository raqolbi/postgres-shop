# Database sebuah toko kecil

[English](README.md) · **Bahasa Indonesia**

File-file di balik seri *[PostgreSQL dari Nol](https://raqolbi.my.id/id/notes/postgres-from-scratch/)*: database sebuah toko kecil yang tumbuh dari satu tabel menjadi sejuta pesanan. Serinya sedang ditulis; repositori ini tumbuh bersamanya.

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

`docker compose down -v` menghapus semuanya, termasuk datanya.

Kata sandi di `compose.yaml` hanya untuk latihan: tidak ada port yang terbuka untuk komputer lain.

Setiap bagian seri yang mengubah file punya tag, `part-NN`.

## Lisensi

[MIT](LICENSE)
