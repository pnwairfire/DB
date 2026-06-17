FROM mcr.microsoft.com/mssql/server:2017-latest AS production

USER root

# Create a directory for our scripts
RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app

# Copy all the build scripts into the container
COPY build /usr/src/app/build

# Copy our setup scripts
COPY setup.sh /usr/src/app/setup.sh
COPY entrypoint.sh /usr/src/app/entrypoint.sh
COPY db_init.sql /usr/src/app/db_init.sql

# Set permissions
RUN chmod +x /usr/src/app/setup.sh /usr/src/app/entrypoint.sh

# SQL Server 2017 runs as root by default

# Set the entrypoint
ENTRYPOINT ["./entrypoint.sh"]
