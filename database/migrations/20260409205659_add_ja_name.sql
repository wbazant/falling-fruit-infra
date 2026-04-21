-- migrate:up
alter table types add column ja_name text;

-- migrate:down
alter table types drop column ja_name;
