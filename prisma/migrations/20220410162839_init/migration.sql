-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Project" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "name" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "ProjectUser" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "userId" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    CONSTRAINT "ProjectUser_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "ProjectUser_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE "Variable" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "projectId" TEXT NOT NULL,
    CONSTRAINT "Variable_projectId_fkey" FOREIGN KEY ("projectId") REFERENCES "Project" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

INSERT INTO User (id, name, email) VALUES ('9447ca3b-92f0-4fb1-a9fc-90bf7ee4cb30', 'Jose', 'jose@email.com');
INSERT INTO User (id, name, email) VALUES ('87abc903-c3de-457e-cf9a-0937ac5b24e1', 'Andrea', 'andrea@email.com');

INSERT INTO Project (id, name) VALUES ('53efd933-f722-4575-983d-75750ad97365', 'CookBook');
INSERT INTO Project (id, name) VALUES ('9c14e680-62b4-4af6-b817-296610922ae9', "CookBook Second edition!");

INSERT INTO ProjectUser (id, projectId, userId) VALUES ('55f24090-d32d-4b67-8ed4-d2c1c02fef82','53efd933-f722-4575-983d-75750ad97365', '9447ca3b-92f0-4fb1-a9fc-90bf7ee4cb30');
INSERT INTO ProjectUser (id, projectId, userId) VALUES ('d22687a5-5529-4488-b75f-e1ff44493468','9c14e680-62b4-4af6-b817-296610922ae9', '9447ca3b-92f0-4fb1-a9fc-90bf7ee4cb30');
INSERT INTO ProjectUser (id, projectId, userId) VALUES ('1f69a881-ec45-4804-9e66-2395165338df','9c14e680-62b4-4af6-b817-296610922ae9', '87abc903-c3de-457e-cf9a-0937ac5b24e1');

INSERT INTO Variable (id, key, value, projectId) VALUES ('c62bfb74-cd82-11ec-9d64-0242ac120002', 'MAIN_PASSWORD', "heslo123", '53efd933-f722-4575-983d-75750ad97365');
INSERT INTO Variable (id, key, value, projectId) VALUES ('e3b6636e-cd82-11ec-9d64-0242ac120002', 'DATABASE', "./db.dev", '53efd933-f722-4575-983d-75750ad97365');
INSERT INTO Variable (id, key, value, projectId) VALUES ('edebdcc4-cd82-11ec-9d64-0242ac120002', 'ALLOW_CONFIG', "true", '53efd933-f722-4575-983d-75750ad97365');
INSERT INTO Variable (id, key, value, projectId) VALUES ('c259ef58-b45e-439e-97cd-92757b3dc695', 'VERSION', "2.9", '53efd933-f722-4575-983d-75750ad97365');
INSERT INTO Variable (id, key, value, projectId) VALUES ('12189d4f-c026-4bd0-9aa5-e9a6d613b422', 'ENVIRONMENT', "dev", '9c14e680-62b4-4af6-b817-296610922ae9');
INSERT INTO Variable (id, key, value, projectId) VALUES ('72da5f6d-1021-4de7-b14d-7c64e10784d9', 'APPLICATION', "TestApp", '9c14e680-62b4-4af6-b817-296610922ae9');

