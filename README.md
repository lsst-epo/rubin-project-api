# Rubin Craft CMS Starter Project

## Generating a New Project from this Repo

If you are viewing this README on GitHub you will see a green button above with the text "Use this template". Click that button to create a brand new repository for your new project. This README, along with the files/folders, will be copied over to the new repo and can be used as instructions on how to get up-and-going fairly quickly.

# Craft Headless CMS Backend/API

Headless Craft CMS 5 backend intended to be used with the Rubin EPO [rubin-next-js-starter](https://github.com/lsst-epo/rubin-next-js-starter/).

## Set up and run the project locally

1. Install [Docker](https://docs.docker.com/get-docker/)
2. Clone this repository
3. Add a `docker-compose-local-db.yml` file (based on `docker-compose-local-db.sample.yml`) and provide values appropriate to your local dev environment
4. If running for the first time, Docker will create a local PostgreSQL database based on the `db.sql` file in `/db` and a local Redis cache container
5. Install Composer packages (using Docker `composer:2` so PHP extensions are handled cleanly while respecting the `php: 8.2` platform config):

```shell
docker run --rm -v ${PWD}/api:/app -w /app composer:2 composer install --ignore-platform-req=ext-* --no-interaction --prefer-dist
```

6. Build and spin up containers:

```shell
docker compose -f docker-compose-local-db.yml up --build
```

7. Subsequent bringing up of containers you've already built:

```shell
docker compose -f docker-compose-local-db.yml up
```

8. Go to `<PRIMARY_SITE_URL>/admin` (probably <http://localhost:8080/admin>) to administer the site
9. Default admin username and password, as included in the `db.sql` file, is `example / password`

#### Useful Docker commands for local development

1. Cleaning house: `docker volume prune` & `docker system prune`
2. Spin stuff down politely: `docker compose -f docker-compose-local-db.yml down`
3. List running containers: `docker ps`
4. Peek inside running containers: `docker exec -it <CONTAINER-ID> /bin/sh`
5. Create a backup of your db:

```shell
docker exec -it <postgres CONTAINER ID> /bin/sh
pg_dump -U <DB_USER> <DB_NAME> > db.sql
```

6. Copy file from running container to local machine: `docker cp <CONTAINER_ID>:path/to/file path/to/destination`
7. When you need to run Composer commands: `docker run --rm -v ${PWD}/api:/app -w /app composer:2 composer <command>`
8. After ssh-ing into a live GAE instance, by way of the GCP console interface, you can ssh into a running container: `docker exec -ti gaeapp sh`
9. When working locally, in order to ensure the latest Docker `craft-base-image` is used: `docker pull us-central1-docker.pkg.dev/skyviewer/public-images/craft-base-image:latest`
