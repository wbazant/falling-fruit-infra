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

```
sudo apt-get install -y postgresql postgis postgresql-postgis
sudo service postgresql start
```

#### configure database
This creates a new database with the right schema:
```
scripts/configure-database.sh
```


## Deployment

```
ssh falling-fruit-server "scripts/deploy.sh <build target|all>"
```

- frontend build
- backend build
- update crontab
- apply database migrations
- restart


## How to contribute

### Writing migrations

If you configured a local database, you can do:

```
cd database
dbmate new 'name_of_your_migration_here'
```

Then edit a newly created file. Check it with
```
dbmate migrate
dbmate status

dbmate rollback
dbmate status
```
If both directions apply cleanly, you can commit the change and submit a pull request.  

