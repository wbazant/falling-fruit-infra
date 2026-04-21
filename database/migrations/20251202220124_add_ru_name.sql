-- migrate:up
alter table types add column ru_name text;

-- migrate:down
alter table types drop column ru_name;
