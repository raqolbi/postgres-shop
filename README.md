# The database of a small shop

**English** · [Bahasa Indonesia](README.id.md)

The files behind the series *[PostgreSQL from Scratch](https://raqolbi.my.id/notes/postgres-from-scratch/)*: the database of a small shop that grows from one table to a million orders. The series is being written; this repository grows along with it.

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

`docker compose down -v` removes everything, data included.

The password in `compose.yaml` is for practice only: no port is open to other computers.

Each part of the series that changes a file has a tag, `part-NN`.

## License

[MIT](LICENSE)
