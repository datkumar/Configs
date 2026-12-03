# PostgreSQL <img alt="PostgreSQL" src="../assets/postgres.svg" height="28">

- [PostgreSQL ](#postgresql-)
  - [PostgreSQL packages](#postgresql-packages)
  - [Installing Postgres via PGDG repo](#installing-postgres-via-pgdg-repo)
  - [Post-install steps](#post-install-steps)
  - [Installing PgAdmin4](#installing-pgadmin4)
    - [Installing via PgAdmin repo](#installing-via-pgadmin-repo)
      - [Installing PgAdmin as Container in Fedora](#installing-pgadmin-as-container-in-fedora)
  - [Install DBeaver ](#install-dbeaver-)

Go to the [Postgres Linux downloads page](https://www.postgresql.org/download/linux/), select your distro and postgres version. Then proceed with the mentioned steps

You can either install Postgres via your Linux distro's **package manager** (`dnf`, `apt` etc.) or via the packages from the **PGDG** (PostgreSQL Global Development Group) repo. Installing from the PGDG repo is better as you get the latest up-to-date releases of all the packages

Whichever one you pick **don't mix packages** between the two i.e. install all your packages from only either one of the two methods, NOT like `postgres-` packages from package manager and `pgadmin4` ones from PGDG. This is done to avoid conflicts

## PostgreSQL packages

This is an overview of the various library packages available for Linux. Here, `XX` denotes version number. The package names are different for respective Linux distro's repositories (`apt` for Ubuntu/Debian and `dnf` for Fedora/RHEL):

- `postgresql-common` (apt only): cluster-management wrapper available **ONLY for Debian and Ubuntu** systems. It enables running multiple PostgreSQL versions and clusters side by side and includes the official helper configuration script
- `postgresql-XX` (apt) or `postgresqlXX-server` (dnf): core database server. Includes everything needed to run a PostgreSQL DB server instance on your machine. Includes server binaries like `postgres` daemon, init-tools, config files etc
- `postgresql-client-XX` (apt) or `postgresqlXX-client` (dnf): client libraries and client binaries like `psql` to connect to any PostgreSQL server (local or remote)
- `postgresqlXX-contrib` (dnf only): extension modules to add extra functionality to PostgreSQL such as `hstore` (key-value data type), `pg_stat_statements` (query execution statistics), `tablefunc` (crosstab/pivot functions), `pg_trgm` (trigram similarity/indexing) etc
- `postgresql-doc-XX` (apt) or `postgresqlXX-docs` (dnf): documentation
- `pgAdmin4`: A GUI tool for managing PostgreSQL databases, has both browser and desktop app interfaces

<!-- - `postgresql` : Core PostgreSQL client utilities like `psql`, `pg_dump`, `pg_restore` -->
<!-- - `libpq`: The C library for interfacing with PostgreSQL -->

---

## Installing Postgres via PGDG repo

Referring the PGDG download page instructions [for Ubuntu/Debian](https://www.postgresql.org/download/linux/ubuntu/) and [for Fedora/RHEL](https://www.postgresql.org/download/linux/redhat/):

> Due to the shorter support cycle on Fedora, some latest version of PostgreSQL might not be available for Fedora. So you would have to install package for an earlier Fedora release or install a lower postgres version

- Set up the **PGDG repo** in your package manager and install PostgreSQL packages:

  Steps for **Ubuntu/Debian**:

  ```sh
  # Install prerequisites:
  sudo apt install -y curl ca-certificates gpg
  # Install prerequisites and cluster management package:
  sudo apt install -y postgresql-common
  # Run automated PGDG repository configuration script
  sudo /usr/share/postgresql-common/pgdg/apt.postgresql.org.sh
  # Install server, client and documentation packages
  sudo apt update
  sudo apt install postgresql-19 postgresql-client-19 postgresql-doc-19
  ```

  Steps for **Fedora/RHEL**:

  ```sh
  # Install prerequisites:
  sudo dnf install -y curl ca-certificates gpg
  # Install the repository RPM:
  sudo dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/F-45-x86_64/pgdg-fedora-repo-latest.noarch.rpm
  # Install PostgreSQL packages: server, client, extension modules and docs
  sudo dnf install postgresql19 postgresql19-server postgresql19-contrib postgresql19-docs
  # Initialize the database
  sudo /usr/pgsql-19/bin/postgresql-19-setup initdb
  ```

- Enable automatic start of the `postgresql` service on device bootup. Start the service and verify that it is running:

  ```sh
  # For Ubuntu/Debian:
  sudo systemctl enable postgresql
  sudo systemctl start postgresql
  sudo systemctl status postgresql

  # For Fedora/RHEL:
  sudo systemctl enable postgresql-19
  sudo systemctl start postgresql-19
  sudo systemctl status postgresql-19
  ```

<details markdown="1">
<summary>Expand this to see what the status output should look like</summary>

**Ubuntu** status output:

```sh
$ pg_lsclusters
Ver Cluster Port Status Owner    Data directory              Log file
19  main    5432 online postgres /var/lib/postgresql/19/main /var/log/postgresql/postgresql-19-main.log

$ sudo systemctl status postgresql
[sudo: authenticate] Password:
● postgresql.service - PostgreSQL RDBMS
     Loaded: loaded (/usr/lib/systemd/system/postgresql.service; enabled; preset: enabled)
     Active: active (exited) since Wed 2026-11-25 17:40:54 IST; 22h ago
 Invocation: 6665340e8d4540f28abae7df6e27d5b1
   Main PID: 1768 (code=exited, status=0/SUCCESS)
   Mem peak: 1.7M
        CPU: 16ms

Nov 25 17:40:54 Ideapad systemd[1]: Starting postgresql.service - PostgreSQL RDBMS...
Nov 25 17:40:54 Ideapad systemd[1]: Finished postgresql.service - PostgreSQL RDBMS.
```

**Fedora** status output:

```sh
● postgresql-19.service - PostgreSQL 19 database server
    Loaded: loaded (/usr/lib/systemd/system/postgresql-19.service; enabled; preset: disabled)
    Drop-In: /usr/lib/systemd/system/service.d
            └─10-timeout-abort.conf
    Active: active (running) since Thu 2026-11-26 15:18:36 IST; 19s ago
Invocation: 21577e2a399f4a3eaa1d09d6414bd875
      Docs: https://www.postgresql.org/docs/19/static/
    Process: 73070 ExecStartPre=/usr/pgsql-19/bin/postgresql-19-check-db-dir "\${PGDATA}" (code=exited, status=0/SUCCESS)
  Main PID: 73073 (postgres)
      Tasks: 9 (limit: 37387)
    Memory: 25.6M (peak: 26.6M)
        CPU: 38ms
    CGroup: /system.slice/postgresql-19.service
            ├─73073 /usr/pgsql-19/bin/postgres -D /var/lib/pgsql/19/data/
            ├─73074 "postgres: syslogger "
            ├─73075 "postgres: io worker 0"
            ├─73076 "postgres: io worker 1"
            ├─73077 "postgres: checkpointer "
            ├─73078 "postgres: background writer "
            ├─73080 "postgres: walwriter "
            ├─73081 "postgres: autovacuum launcher "
            └─73082 "postgres: logical replication launcher "

Nov 26 15:18:36 fedora-pc systemd[1]: Starting postgresql-19.service - PostgreSQL 19 database server...
Nov 26 15:18:36 fedora-pc postgres[73073]: 2026-11-26 15:18:36.810 IST [73073] LOG:  redirecting log output to logging collector process
Nov 26 15:18:36 fedora-pc postgres[73073]: 2026-11-26 15:18:36.810 IST [73073] HINT:  Future log output will appear in directory "log".
Nov 26 15:18:36 fedora-pc systemd[1]: Started postgresql-19.service - PostgreSQL 19 database server.
```

</details>

<br>

> You can explore the contents of the various database folder locations such as the data-directory called `PGDATA`, log directory, the `pg_hba.conf` for Host-based Authentication config and much more

<details markdown="1">
<summary>Expand this to see the various contents of your installation</summary>

Below are the **Debian/Ubuntu** installation's locations:

```sh
$ sudo ls -F /var/lib/postgresql/19/main
PG_VERSION  global/        pg_dynshmem/   pg_logical/    pg_notify/    pg_serial/     pg_stat/      pg_subtrans/  pg_twophase/  pg_xact/              postmaster.opts
base/       pg_commit_ts/  pg_hosts.conf  pg_multixact/  pg_replslot/  pg_snapshots/  pg_stat_tmp/  pg_tblspc/    pg_wal/       postgresql.auto.conf  postmaster.pid

$ ls -F /var/log/postgresql/
postgresql-19-main.log

$ ls -F /etc/postgresql/19/main/
conf.d/  environment  pg_ctl.conf  pg_hba.conf  pg_ident.conf  postgresql.conf  start.conf
```

Below are the **Fedora** installation's locations. The `initdb.log` file contains the DB initialization log

```sh
$ sudo ls -F /var/lib/pgsql/19
backups/  data/  initdb.log

$ sudo ls -F /var/lib/pgsql/19/data
base/             log/           pg_hba.conf    pg_logical/    pg_replslot/   pg_stat/      pg_tblspc/    pg_wal/               postgresql.conf
current_logfiles  pg_commit_ts/  pg_hosts.conf  pg_multixact/  pg_serial/     pg_stat_tmp/  pg_twophase/  pg_xact/              postmaster.opts
global/           pg_dynshmem/   pg_ident.conf  pg_notify/     pg_snapshots/  pg_subtrans/  PG_VERSION    postgresql.auto.conf  postmaster.pid

$ sudo ls -F /var/lib/pgsql/19/data/log
postgresql-Thu.log
```

</details>

---

## Post-install steps

Run `psql --help` to know available options

> Postgres uses [Ident Authentication](https://www.postgresql.org/docs/current/auth-ident.html) to automatically match UNIX usernames with Postgres usernames. See the `pg_ident.conf` file defines the mapping. While creating first user, make sure the name is same as your device's hostname (check via `whoami` command)

- Launch `psql` first-time with root login: as user `postgres`, connect to DB `postgres`

  ```sh
  sudo -u postgres psql
  ```

- Set password for admin user `postgres`:

  ```sh
  postgres=# \password postgres
  Enter new password for user "postgres":
  Enter it again:
  postgres=#
  ```

- Create a user named `kumar` (replace it with your hostname) and a DB whose owner is this user. Make this user as a super-user as well as grant it all privileges over this created DB:

  ```sql
  postgres=# CREATE USER kumar WITH PASSWORD 'abcd123';
  CREATE ROLE
  postgres=# ALTER USER kumar SUPERUSER;
  ALTER ROLE
  postgres=# CREATE DATABASE my_db OWNER kumar;
  CREATE DATABASE
  postgres=# GRANT ALL PRIVILEGES ON DATABASE my_db TO kumar;
  GRANT
  postgres=# \q
  ```

  You can also use `createuser` to create a new user from your shell:

  ```sh
  $ createuser --interactive
  Enter name of role to add: client_user
  Shall the new role be a superuser? (y/n) n
  Shall the new role be allowed to create databases? (y/n) n
  Shall the new role be allowed to create more new roles? (y/n) n
  ```

- Edit the `pg_hba.conf` file to use `scram-sha-256` authentication method for local Unix socket connections too:

  ```sh
  # "local" is for Unix domain socket connections only
  local   all             all                                     scram-sha-256
  # IPv4 local connections:
  host    all             all             127.0.0.1/32            scram-sha-256
  # IPv6 local connections:
  host    all             all             ::1/128                 scram-sha-256
  # Allow replication connections from localhost, by a user with the
  # replication privilege.
  local   replication     all                                     peer
  host    replication     all             127.0.0.1/32            scram-sha-256
  host    replication     all             ::1/128                 scram-sha-256
  ```

  Restart the `postgresql` service for the change to take effect:

  ```sh
  sudo systemctl restart postgresql       # For Ubuntu/Debian
  sudo systemctl restart postgresql-19    # For Fedora/RHEL
  ```

- Now, attempt to connect to your created DB as your created user. If no user provided to `psql`, it is assumed to be same as your hostname (my hostname as well as created DB user name is `kumar`). Similarly, DB name is assumed to same as the user name if not provided. The default values for host and port are `localhost` and `5432`

  ```sh
  ~
  $ psql my_db
  Password for user kumar:
  psql (19.0)
  Type "help" for help.
  ```

- List users and databases to verify what you had created exists in Postgres

  ```sh
  ~
  $ psql my_db
  Password for user kumar:
  psql (19.0)
  Type "help" for help.

  my_db=# \l
                                                      List of databases
    Name    |  Owner   | Encoding | Locale Provider |   Collate   |    Ctype    | Locale | ICU Rules |   Access privileges
  -----------+----------+----------+-----------------+-------------+-------------+--------+-----------+-----------------------
  my_db     | kumar    | UTF8     | libc            | en_US.UTF-8 | en_US.UTF-8 |        |           | =Tc/kumar            +
            |          |          |                 |             |             |        |           | kumar=CTc/kumar
  postgres  | postgres | UTF8     | libc            | en_US.UTF-8 | en_US.UTF-8 |        |           |
  template0 | postgres | UTF8     | libc            | en_US.UTF-8 | en_US.UTF-8 |        |           | =c/postgres          +
            |          |          |                 |             |             |        |           | postgres=CTc/postgres
  template1 | postgres | UTF8     | libc            | en_US.UTF-8 | en_US.UTF-8 |        |           | =c/postgres          +
            |          |          |                 |             |             |        |           | postgres=CTc/postgres
  (4 rows)

  my_db=# \du
                                List of roles
    Role name  |                         Attributes
  -------------+------------------------------------------------------------
  client_user |
  kumar       | Superuser
  postgres    | Superuser, Create role, Create DB, Replication, Bypass RLS

  my_db=#
  ```

Here are some useful shorthand commands:

- List Tables: `\dt`
- Describe table schema: `\d some_table_name`
- Connect to another database: `\c db_name`
- Clear screen: `Ctrl + l`
- Quit: `\q` or `Ctrl d`
- Show more slash commands: `\?`

## Installing PgAdmin4

> If the current version of your Linux distro is **supported**, THEN ONLY install via PgAdmin repo steps, else install it as a container or use DBeaver instead

Following the installation instructions from PgAdmin download page [for Ubuntu/Debian (apt)](https://www.pgadmin.org/download/pgadmin-4-apt/) and for [Fedora/RHEL (rpm)](https://www.pgadmin.org/download/pgadmin-4-rpm/):

### Installing via PgAdmin repo

Steps for **Ubuntu/Debian**:

```sh
# Install the public key for the repository (if not done previously)
curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor --yes -o /etc/apt/keyrings/packages-pgadmin-org.gpg

# Create the repository configuration file:
sudo tee /etc/apt/sources.list.d/pgadmin4.sources > /dev/null <<EOF
Types: deb
URIs: https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(. /etc/os-release && echo ${UBUNTU_CODENAME:-$VERSION_CODENAME})
Suites: pgadmin4
Components: main
Signed-By: /etc/apt/keyrings/packages-pgadmin-org.gpg
EOF

# Remove the configuration file used by older versions of these instructions (if present) and update
sudo rm -f /etc/apt/sources.list.d/pgadmin4.list
sudo apt update

# Install PgAdmin for both desktop and web modes
sudo apt install pgadmin4

# Configure the Apache webserver for pgadmin4-web
sudo /usr/pgadmin4/bin/setup-web.sh
```

Steps for **Fedora** (doesn't work for some versions):

```sh
# Uninstall any pgAdmin repo packages that you may already have
sudo rpm -e pgadmin4-fedora-repo

# Set up the PgAdmin repository:
sudo rpm -i https://ftp.postgresql.org/pub/pgadmin/pgadmin4/yum/pgadmin4-fedora-repo-2-1.noarch.rpm

# Install PgAdmin for both desktop and web modes:
sudo yum install pgadmin4

# Run the web setup script to configure pgadmin4-web
sudo /usr/pgadmin4/bin/setup-web.sh
```

> If you get **404 errors** during the `sudo yum install pgadmin4` step, **do NOT proceed** with the installation as your Fedora version is not available as supported in the official repo. So remove the repo and install PgAdmin as a container

#### Installing PgAdmin as Container in Fedora

To install PgAdmin as a [`dpage/pgadmin4`](https://hub.docker.com/r/dpage/pgadmin4/) **container** available from DockerHub, I'm setting it up via `podman` (you can use Docker too):

```sh
# Remove the pgAdmin repo
$ sudo dnf remove pgadmin4

# Create a persistent data folder and verify it
$ mkdir -p ~/.local/share/pgadmin4-data
$ ls -ld ~/.local/share/pgadmin4-data
drwxr-xr-x@ - kumar 27 Nov 01:20 /home/kumar/.local/share/pgadmin4-data

# Configure and run the container. Replace the email, password values with your own
$ podman run -d \
  --name pgadmin4 \
  -p 5050:80 \
  -v ~/.local/share/pgadmin4-data:/var/lib/pgadmin:Z,U \
  -e "PGADMIN_DEFAULT_EMAIL=sample@abc.com" \
  -e "PGADMIN_DEFAULT_PASSWORD=abcd123" \
  docker.io/dpage/pgadmin4

# Verify the container is up
$ podman ps
CONTAINER ID  IMAGE                            COMMAND     CREATED        STATUS        PORTS                          NAMES
7d0189dd55c4  docker.io/dpage/pgadmin4:latest              2 minutes ago  Up 2 minutes  0.0.0.0:5050->80/tcp, 443/tcp  pgadmin4

# Enable user lingering for automatic startup (lets systemd service run even when logged out)
$ loginctl enable-linger "$USER"
$ loginctl show-user "$USER" --property=Linger
Linger=yes

# Remove the ad-hoc podman run container first so systemd owns it cleanly
$ podman stop pgadmin4 && podman rm pgadmin4
pgadmin4
pgadmin4
# Create a Quadlet unit file for auto-start (manages pgAdmin4 automatically with systemd)
$ mkdir -p ~/.config/containers/systemd
$ cat <<'EOF' > ~/.config/containers/systemd/pgadmin4.container
[Unit]
Description=pgAdmin 4 web interface
After=network-online.target

[Container]
Image=docker.io/dpage/pgadmin4:latest
ContainerName=pgadmin4
PublishPort=5050:80
Volume=%h/.local/share/pgadmin4-data:/var/lib/pgadmin:Z,U
Environment=PGADMIN_DEFAULT_EMAIL=admin@example.com
Environment=PGADMIN_DEFAULT_PASSWORD=ChangeMe123!

[Service]
Restart=always

[Install]
WantedBy=default.target
EOF
$ systemctl --user daemon-reload
$ systemctl --user start pgadmin4.service

# Verify the systemd configured pgadmin4 service is running
$ systemctl --user status pgadmin4
● pgadmin4.service - pgAdmin 4 web interface
     Loaded: loaded (/home/kumar/.config/containers/systemd/pgadmin4.container; generated)
    Drop-In: /usr/lib/systemd/user/service.d
             └─10-timeout-abort.conf
     Active: active (running) since Fri 2026-11-27 01:28:53 IST; 11s ago
 Invocation: e06b804fc2674b388bc89978e57b70eb
   Main PID: 53112 (conmon)
      Tasks: 9 (limit: 37387)
     Memory: 249.9M (peak: 252.9M)
        CPU: 8.873s
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/pgadmin4.service
             ├─libpod-payload-e97ed09dfb17efb9fffed1017a20a12d91f4450cb31d21b49b1403579ccc7713
             │ ├─53114 /venv/bin/python3-cap /venv/bin/gunicorn --limit-request-line 8190 --limit-request-fields 100 --limit-request-field_size 8190 --timeout 86400 --bind "[::]:80" -w 1 --threads 25 --access-logfile - -c gunicorn_confi>
             │ ├─53238 /usr/libexec/postfix/master -w
             │ ├─53239 pickup -l -t unix -u
             │ ├─53240 qmgr -l -t unix -u
             │ └─53257 /venv/bin/python3-cap /venv/bin/gunicorn --limit-request-line 8190 --limit-request-fields 100 --limit-request-field_size 8190 --timeout 86400 --bind "[::]:80" -w 1 --threads 25 --access-logfile - -c gunicorn_confi>
             └─runtime
               ├─53109 /usr/bin/pasta --config-net -t 5050-5050:80-80 --dns-forward 169.254.1.1 -u none -T none -U none --no-map-gw --quiet --map-guest-addr 169.254.1.2 --netns /run/user/1000/netns/netns-c6aa4e86-209a-af78-4695-a752a19f>
               └─53112 /usr/bin/conmon --api-version 1 -c e97ed09dfb17efb9fffed1017a20a12d91f4450cb31d21b49b1403579ccc7713 -u e97ed09dfb17efb9fffed1017a20a12d91f4450cb31d21b49b1403579ccc7713 -r /usr/bin/crun -b /home/kumar/.local/share/>

$ podman ps
CONTAINER ID  IMAGE                            COMMAND     CREATED         STATUS         PORTS                          NAMES
e97ed09dfb17  docker.io/dpage/pgadmin4:latest              22 seconds ago  Up 23 seconds  0.0.0.0:5050->80/tcp, 443/tcp  pgadmin4
```

---

## Install DBeaver <img alt="DBeaver" src="../assets/dbeaver.svg" height="28">

DBeaver supports all popular SQL databases. It's a free cross-platform database tool for everyone working with data (devs, admins, analysts etc)

As per the [DBeaver Community Edition download](https://dbeaver.io/download/) page, to install it as a `flatpak`:

```sh
flatpak install flathub io.dbeaver.DBeaverCommunity
```
