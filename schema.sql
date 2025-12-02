-- Represent all Weapons available in the game Hades II
CREATE TABLE "weapons" (
    "id" INT,
    "name" TEXT NOT NULL UNIQUE,
    PRIMARY KEY("id")
);

-- Represent all Aspects (variations) on Weapons
CREATE TABLE "aspects" (
   "id" INT,
   "weapon_id" INT,
   "name" TEXT NOT NULL UNIQUE,
   "hidden" INT NOT NULL CHECK("hidden" IN (0, 1)),
   PRIMARY KEY("id"),
   FOREIGN KEY("weapon_id") REFERENCES "id"("weapons")
);

-- Represent in game materials to unlock each rank of a Weapon's Aspects
CREATE TABLE "aspect_unlock" (
    "id" INT,
    "aspect_id" INT,
    "rank" INT CHECK("rank" IN (1, 2, 3, 4, 5)),
    "nightmare" INT NOT NULL DEFAULT 0,
    "other_materials" TEXT NOT NULL DEFAULT 'none',
    PRIMARY KEY("id"),
    FOREIGN KEY("aspect_id") REFERENCES "id"("aspects")
);

-- Represent NPCs that can be interacted with in game; some offer Boons (power-ups) during runs
CREATE TABLE "npcs" (
    "id" INT,
    "name" TEXT NOT NULL UNIQUE,
    "affiliation" TEXT NOT NULL CHECK("affiliation" IN
        ('underworld', 'olympus', 'unseen', 'none')),
    PRIMARY KEY("id")
);

-- Represent Boons and Keepsakes available from NPCs
CREATE TABLE "boons_keepsakes" (
    "id" INT,
    "name" TEXT NOT NULL UNIQUE,
    "npc_id" INT,
    "effect" TEXT NOT NULL,
    "type" TEXT NOT NULL CHECK("type" IN
        ('boon', 'keepsake'))
    PRIMARY KEY("id"),
    FOREIGN KEY("npc_id") REFERENCES "id"("npcs")
);

-- Create indexes for common searches
CREATE INDEX "weapon_name_search" ON "weapons" ("name");
CREATE INDEX "aspect_name_search" ON "aspects" ("name");
CREATE INDEX "npc_name_search" ON "npcs" ("name");
CREATE INDEX "boon_keepsake_name_search" ON "boons" ("name");
