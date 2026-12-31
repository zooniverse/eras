# ERAS
Enhanced Running Average Stats Service

Zooniverse's Stats Service Measuring Volunteer Effort and Contribution.

## Full Documentation

See the [Documentation Site](https://zooniverse.github.io/eras) or our [Wiki](https://github.com/zooniverse/eras/wiki) for full documentation, examples, operational details and other information

## Running App Locally With Docker
```
docker-compose build
docker-compose run --rm eras bundle install
docker-compose run --rm eras rails db:create
docker-compose run --rm eras rails db:migrate
docker-compose up
```

If running into errors of missing tables/continuous aggregates run the following:
```
docker-compose run --rm eras rake db:setup:development
```

### Running Specs Locally
```
docker-compose run  --rm -e RAILS_ENV=test eras bundle exec rspec
```

## TROUBLESHOOTING 
### Post-Rails 7.1
As of Rails 7.1, when running
```
rails db:migrate
OR
docker-compose run --rm eras rails db:migrate
```
the schemas of the timescaledb extension gets dumped (when they should be ignored by schemadumper) which leads to issues when running tests in CI. 

A current workaround is to manually REMOVE the following 7 lines from `schema.rb`
```
  create_schema "_timescaledb_cache"
  create_schema "_timescaledb_catalog"
  create_schema "_timescaledb_config"
  create_schema "_timescaledb_functions"
  create_schema "_timescaledb_internal"
  create_schema "timescaledb_experimental"
  create_schema "timescaledb_information"
``` 
after a `rails db:migrate` is run. 

There is a fix in Rails that has not been released yet as of Dec 30, 2026. 
Rails PR for the fix found here: https://github.com/rails/rails/pull/58878

### Post Rails 8.0
Starting Rails 8, running `db:migrate` on a fresh database will load schema before running migrations.
Since our schema.rb only captures the tables but not continuous aggregates or tables being hypertables, on a fresh local run, you will run into errors regarding missing tables/continuous aggregates. 

If running into errors of missing tables/continuous aggregates run the following:
```
docker-compose run --rm eras rake db:setup:development
```
See: https://guides.rubyonrails.org/8_0_release_notes.html#active-record-notable-changes for more info. 

## Running Dual Booted App Locally With Docker
Set up using https://github.com/ombulabs/claude-code_dual-boot-skill which uses https://github.com/fastruby/next_rails `next_rails` gem  

### Using docker-compose-rails-next for env setup
```
docker-compose -f docker-compose-rails-next.yml build
docker-compose -f docker-compose-rails-next.yml run --rm eras bundle install
docker-compose -f docker-compose-rails-next.yml run --rm eras rails db:create
docker-compose -f docker-compose-rails-next.yml run --rm eras rails db:migrate

docker-compose -f docker-compose-rails-next.yml run --service-ports --rm eras bash

## To run bash in test env
docker-compose -f docker-compose-rails-next.yml run --rm -e RAILS_ENV=test eras bash
```
