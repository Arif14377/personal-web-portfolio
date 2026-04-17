# Web Personal Portfolio
Web personal untuk developer untuk showcase dan mengelola projects portfolio.

# Fitur
- Halaman public (showcase)
- Halaman admin (manage profil dan projects)

# Package yang dibutuhkan
## gin gonic
```bash
go get -u github.com/gin-gonic/gin
```

## golang-migrate
```bash
curl -L https://github.com/golang-migrate/migrate/releases/latest/download/migrate.linux-amd64.tar.gz | tar xvz
sudo mv migrate /usr/local/bin
```

buat file migration
```bash
mkdir migrations
migrate create -ext sql -dir migrations -seq create_initial_table
```

menjalankan migration
```bash
migrate -path migrations -database "postgres://postgres:password@localhost:5432/mydb?sslmode=disable" up
```

```bash
migrate -path backend/migrations -database "postgres://user:password@host:5432/nama-db?sslmode=disable" up
```

# ENDPOINT
| METHOD | PATH | AUTH | NOTES |
| --- | --- | --- | --- |
| GET | /api/v1/profile | NO | mendapatkan data profile |
| GET | /api/v1/projects | NO | mendapatkan data projects |
| POST | /api/v1/profile | YES | membuat data profile |
| PATCH | /api/v1/profile/:id | YES | mengganti data profile |
| POST | /api/v1/projects | YES | membuat project baru |
| PATCH | /api/v1/projects/:id | YES | mengedit data projects
| DELETE | /api/v1/projects/:id | YES | menghapus data product berdasarkan id |