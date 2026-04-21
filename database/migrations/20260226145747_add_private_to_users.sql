-- migrate:up
alter table users add column private boolean;
update users set private = name is null;
alter table users alter column private set not null;
alter table users alter column private set default false;

-- migrate:down
alter table users drop column private;
