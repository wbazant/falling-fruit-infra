# falling-fruit-infra

This repository holds the infrastructure-as-code definitions for various components needed to run Falling Fruit. We currently use a single rented server.


## Configuration

To start from scratch on a new server:

```
ssh falling-fruit-server
git clone github.com/falling-fruit/falling-fruit-infra .
scripts/configure.sh
```

This installs the needed tools.

### database
#### install dbmate

TODO a couple of options:

https://github.com/amacneil/dbmate#installation

Docker available, but so is npm and installing the binary locally. I just installed the binary to my laptop.


#### install postgresql

I just did `apt install postgresql`. 

```
sudo service postgresql start
```

#### install postgis

PostGIS is required for geographic data support. It is installed automatically by `configure-database.sh`, but can also be installed manually:

```
sudo apt-get install -y postgis postgresql-postgis
```

#### create env file

## Deployment

```
ssh falling-fruit-server "scripts/deploy.sh <build target|all>"
```

- frontend build
- backend build
- update crontab
- apply database migrations
- restart
