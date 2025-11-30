CREATE SCHEMA IF NOT EXISTS test;

CREATE SEQUENCE IF NOT EXISTS test.user_id_seq START WITH 1 INCREMENT BY 1;
CREATE TABLE IF NOT EXISTS test.app_user
(
    id       BIGINT       NOT NULL,
    email    VARCHAR(255) NOT NULL,
    username VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);
INSERT INTO test.app_user (id, email, username)
VALUES ((SELECT NEXTVAL('test.user_id_seq')), 'test@test.com', 'test');
ALTER SEQUENCE IF EXISTS test.user_id_seq INCREMENT BY 50;

CREATE SEQUENCE IF NOT EXISTS test.task_id_seq START WITH 1 INCREMENT BY 50;
CREATE TABLE IF NOT EXISTS test.task
(
    id        BIGINT       NOT NULL,
    author_id BIGINT       NOT NULL,
    number    BIGINT       NOT NULL,
    name      VARCHAR(255) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_task_author FOREIGN KEY (author_id) REFERENCES test.app_user
);