# Simons CMAP Database

This repository hosts the logic and constructs of the Simons CMAP database, containerized for local development and deployment using SQL Server.

## Prerequisites

- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Local Setup

To get the database running locally in a container, follow these steps:

### 1. Environment Configuration

Create a `.env` file in the `mssql/` directory. You can use the provided `.env.example` as a template:

```bash
cp mssql/.env.example mssql/.env
```

Add the following environment variables to the `.env` file:

| Variable | Description | Example |
| :--- | :--- | :--- |
| `MSSQL_SA_PASSWORD` | The password for the `sa` user. Must meet [SQL Server password complexity requirements](https://learn.microsoft.com/en-us/sql/relational-databases/security/strong-passwords). | `StrongPassw0rd!` |

### 2. Start the Database

Run the following command from the `mssql/` directory:

```bash
docker-compose up -d
```

This will:
- Pull the SQL Server 2017 image.
- Build the custom image containing the initialization scripts.
- Start the SQL Server instance.
- Automatically execute `setup.sh` in the background to initialize the database schema and load UDFs/USPs from the `build/` directory.

### 3. Verify the Setup

You can check the logs to ensure the initialization finished successfully:

```bash
docker logs -f cmap_mssql
```

## Repository Structure

- `mssql/Dockerfile`: Defines the custom SQL Server image.
- `mssql/docker-compose.yml`: Orchestrates the database service.
- `mssql/setup.sh`: Script that waits for SQL Server to start and then runs initialization SQL scripts.
- `mssql/build/`: Contains the SQL scripts for tables, UDFs, and USPs.
- `mssql/db_init.sql`: The main entry point for database initialization.