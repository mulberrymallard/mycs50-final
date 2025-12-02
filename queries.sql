-- Find all Aspects given a Weapon name
SELECT * FROM "aspects"
WHERE "weapon_id" IN (
    SELECT "id" FROM "weapons"
    WHERE "name" = 'descura'
);

-- Find unlock materials needed given a Weapon and Aspect name
SELECT * FROM "aspect_unlock"
WHERE "weapon_id" IN (
    SELECT "id" FROM "weapons"
    WHERE "name" = 'lim and oros'
) AND "aspect_id" IN (
    SELECT "id" FROM "aspects"
    WHERE "name" = 'artemis'
);

-- Find all Boons given an NPC name
SELECT * FROM "boons_keepsakes"
WHERE "npc_id" IN (
    SELECT "id" FROM "npcs"
    WHERE "name" = 'hestia'
);

-- Find NPC given a Keepsake name
SELECT * FROM "npcs"
WHERE "id" IN (
    SELECT "npc_id" FROM "boons_keepsakes"
    WHERE "name" = 'ghost onion'
);
