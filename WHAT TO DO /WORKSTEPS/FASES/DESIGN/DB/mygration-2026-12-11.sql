CREATE TABLE "users"(
    "id" BIGINT NOT NULL,
    "name" VARCHAR(20) NOT NULL,
    "email" VARCHAR(20) NOT NULL,
    "avatar_url" VARCHAR(255) NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    "password" VARCHAR(255) NOT NULL,
    "role" VARCHAR(10) NOT NULL);

CREATE INDEX "users_name_index" ON
    "users"("name");

ALTER TABLE
    "users" ADD PRIMARY KEY("id");

ALTER TABLE
    "users" ADD CONSTRAINT "users_name_unique" UNIQUE("name");

ALTER TABLE
    "users" ADD CONSTRAINT "users_email_unique" UNIQUE("email");




CREATE TABLE "projects"(
    "id" BIGINT NOT NULL,
    "user_id" BIGINT NOT NULL,
    "name" VARCHAR(20) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    "status" VARCHAR(255)[] NOT NULL);

ALTER TABLE
    "projects" ADD PRIMARY KEY("id");

CREATE INDEX "projects_user_id_index" ON
    "projects"("user_id");

CREATE TABLE "tasks"(
    "id" BIGINT NOT NULL,
    "project_id" BIGINT NOT NULL,
    "title" VARCHAR(20) NOT NULL,
    "status" VARCHAR(20) NOT NULL
);

ALTER TABLE
    "tasks" ADD PRIMARY KEY("id");

CREATE INDEX "tasks_project_id_index" ON
    "tasks"("project_id");

CREATE TABLE "comments"(
    "id" BIGINT NOT NULL,
    "task_id" BIGINT NOT NULL,
    "user_id" BIGINT NOT NULL,
    "body" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL DEFAULT NOW());

CREATE INDEX "comments_task_id_index" ON
    "comments"("task_id");

ALTER TABLE
    "comments" ADD PRIMARY KEY("id");

ALTER TABLE
    "comments" ADD CONSTRAINT "comments_task_id_unique" UNIQUE("task_id");

CREATE INDEX "comments_user_id_index" ON
    "comments"("user_id");

ALTER TABLE
    "comments" ADD CONSTRAINT "comments_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");

ALTER TABLE
    "comments" ADD CONSTRAINT "comments_task_id_foreign" FOREIGN KEY("task_id") REFERENCES "tasks"("id");

ALTER TABLE
    "projects" ADD CONSTRAINT "projects_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");

ALTER TABLE
    "tasks" ADD CONSTRAINT "tasks_project_id_foreign" FOREIGN KEY("project_id") REFERENCES "projects"("id");
