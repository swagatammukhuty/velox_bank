postgres:
	docker run --name postgres18 -p 5432:5432 -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -d postgres:18-alpine

createdb:
	docker exec -it postgres18 createdb -U postgres velox_bank

dropdb:
	docker exec -it postgres18 dropdb -U postgres velox_bank	

migrateup:
	migrate -path db/migration -database "postgresql://postgres:postgres@localhost:5432/velox_bank?sslmode=disable" -verbose up

migratedown:
	migrate -path db/migration -database "postgresql://postgres:postgres@localhost:5432/velox_bank?sslmode=disable" -verbose down

.PHONY: postgres createdb dropdb migrateup migratedown	