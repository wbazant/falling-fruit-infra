-- migrate:up
alter table routes add column description text;

-- migrate:down
alter table routes drop column description;
