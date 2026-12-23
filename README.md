# The database of a small shop

**English** · [Bahasa Indonesia](README.id.md)

The files behind the series *[PostgreSQL from Scratch](https://raqolbi.my.id/notes/postgres-from-scratch/)*: the database of a small shop that grows from one table to a million orders. The series has thirty parts, from the first `CREATE TABLE` to replication and moving to a new version.

## Run it

You need [Docker](https://docs.docker.com/get-started/get-docker/).

```sh
git clone https://github.com/raqolbi/postgres-shop.git shop
cd shop
docker compose up -d
docker compose exec db psql -U shop
```

At the prompt `shop=#`, load the products:

```text
\i /sql/products.sql
```

| File | What it makes | From part |
| --- | --- | --- |
| `sql/products.sql` | one table with products | 2 |
| `sql/shop.sql` | the whole shop: customers, orders, items | 6 |
| `sql/million.sql` | the same shop with a million orders (about 25 seconds) | 15 |

`shop.sql` and `million.sql` empty the database first.

Two more servers start only when you ask for them: `docker compose --profile replica up -d` (part 27, prepare the primary first) and `docker compose --profile upgrade up -d` (part 28).

`docker compose --profile "*" down -v` removes everything, data included.

The password in `compose.yaml` is for practice only: no port is open to other computers.

Each part of the series that changes a file has a tag, `part-NN`.

## License

[MIT](LICENSE)
