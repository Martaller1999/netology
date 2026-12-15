Домашнее задание 

Марталлер Вадим

задача1
master-slave и master-master различия:

                   |master-slave    | master-master
главный сервер     |     1          | несколько
запись             |  на master     | на всех master
чтение             | master и slave | на всех master
ошибки данных      | маловероятны   | вероятны
отказоустойчивость | переключение   | другой master продолжает работу

задача2 (см. скриншоты)
-настройка docker compose
-настройка master и slave. docker ps, подключение к slave
-SHOW REPLICA STATUS\G
-4 различия между master и slave

задача3
конфигурация master-master репликации:

services:
  postgresql-1:
    image: postgres:13
    container_name: postgresql-1
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    volumes:
      - ./postgresql-1/config/postgresql.conf:/etc/postgresql/postgresql.conf:ro
      - ./postgresql-1/config/pg_hba.conf:/etc/postgresql/pg_hba.conf:ro
      - pgdata1:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    networks:
      - postgres_network
    command:
      - postgres
      - -c
      - config_file=/etc/postgresql/postgresql.conf
      - -c
      - hba_file=/etc/postgresql/pg_hba.conf
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 10s
      timeout: 5s
      retries: 5

  postgresql-2:
    image: postgres:13
    container_name: postgresql-2
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    volumes:
      - ./postgresql-2/config/postgresql.conf:/etc/postgresql/postgresql.conf:ro
      - ./postgresql-2/config/pg_hba.conf:/etc/postgresql/pg_hba.conf:ro
      - pgdata2:/var/lib/postgresql/data
    ports:
      - "5433:5432"
    networks:
      - postgres_network
    command:
      - postgres
      - -c
      - config_file=/etc/postgresql/postgresql.conf
      - -c
      - hba_file=/etc/postgresql/pg_hba.conf
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 10s
      timeout: 5s
      retries: 5

volumes:
  pgdata1:
  pgdata2:

networks:
  postgres_network:
    driver: bridge