create schema if not exists task_tracker;

create table if not exists task_tracker.tasks (
    id serial primary key,
    title varchar(255) not null
);