-- migrate:up
alter table types add column user_id integer references users (id) on delete set null;

-- migrate:down
alter table types drop column user_id;
