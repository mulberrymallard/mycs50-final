# Design Document

By Xin Yi (Cindy) Liu

Video overview: <https://drive.google.com/file/d/1wqRan_8m26qnRnwIeocm8Wy-nI_9Yjpj/view?usp=sharing>

## Scope

This database for the game Hades II by Supergiant Games includes entities that I as a player of the game frequently search for information about. As such, included in the database's scope is:

* Weapons, including basic identifying information
* Aspects, including basic information about each Aspect and which Weapon each Aspect corresponds to
* Aspect unlocks, including materials needed to unlock each Aspect and rank it up
* NPCs, including basic identifying information
* Boons and Keepsakes, including which NPC each boon or keepsake corresponds to, and the effect of each boon or keepsake

Outside of the scope are elements like information on Arcana Cards, Familiars, Gathering Tools, Enemies, Bosses, Quests, Lore, and obtaining materials.

## Functional Requirements

This database will support:

* Looking up Weapons and their related Aspects
* Looking up which Boons/Keepsakes each NPC offers if any
* Looking up how to upgrade each Weapon Aspect

In this iteration, the user will not be able to create loadout mock-ups.

## Representation

Entities are captured in SQLite tables with the following schema.

### Entities

The database includes the following entities:

### Weapons

The `weapons` table includes:

* `id`, which specifies the unique ID for the Weapon as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `name`, which specifies the Weapon's name as `TEXT`, given `TEXT` is appropriate for name fields.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `name` column has an additional `UNIQUE` constraint to ensure that Weapon names are not repeated.

### Aspects

The `aspects` table includes:

* `id`, which specifies the unique ID for the Weapon Aspect as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `weapon_id`, which is the ID of the Weapon that the Aspect corresponds to as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `weapons` table to ensure data integrity.
* `name`, which specifies the Weapon Aspect's name as `TEXT`, given `TEXT` is appropriate for name fields.
* `hidden`, which specifies if the Weapon Aspect is a hidden Aspect or not as either 0 for False and 1 for True. This column is represented with an `INTEGER` type affinity.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `name` column has an additional `UNIQUE` constraint to ensure that Weapon names are not repeated. The `hidden` column has an additional constraint to check if its value is either 0 or 1, corresponding to False and True.

### Aspect Unlock

The `aspect_unlock` table includes:

* `id`, which specifies the unique ID for the Weapon Aspect unlock conditions as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `aspect_id`, which is the ID of Aspect that the unlock conditions correspond to as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `aspects` table to ensure data integrity.
* `rank`, which specifies the rank of the Weapon Aspect as a value between 1 and 5. This column is represented with an `INTEGER` type affinity.
* `nightmare`, which specifies the amount of Nightmare, an in game resource, is needed to unlock the Weapon Aspect rank. This column is represented with an `INTEGER` type affinity.
* `other_materials`, which specifies any other materials needed to unlock the Weapon Aspect rank. This column is represented with a `TEXT` type affinity so the materials can be listed out.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `rank` column has an additional constraint to check if its value is between 1 and 5 (inclusive). The `nightmare` column defaults to 0, and similarly, the `other_materials` column defaults to `none`.

### NPCs

The `npcs` table includes:

* `id`, which specifies the unique ID for the NPC as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `name`, which specifies the NPC's name as `TEXT`, given `TEXT` is appropriate for name fields.
* `affiliation`, which specifies which faction the NPC is affiliated with. This can be one of: `underworld`, `olympus`, `unseen`, or `none`. This column is represented with a `TEXT` type affinity.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `name` column has an additional `UNIQUE` constraint to ensure that Weapon names are not repeated. The  `affiliation` column has an additional constraint to check if its value is one of the following: `underworld`, `olympus`, `unseen`, or `none`.

### Boons and Keepsakes

The `boons_keepsakes` table includes:

* `id`, which specifies the unique ID for the Boon or Keepsake as an `INTEGER`. This column has the `PRIMARY KEY` constraint applied.
* `name`, which specifies the name of the Boon or Keepsake as `TEXT`, given `TEXT` is appropriate for name fields.
* `npc_id`, which is the ID of NPC that the Boon or Keepsake can be obtained from as an `INTEGER`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `npcs` table to ensure data integrity.
* `effect`, which specifies what effect the Boon or Keepsake will provide. This column is represented with a `TEXT` type affinity.
* `type`, which specifies if the entry is either a Boon with `boon`, or a Keepsake with `keepsake`. This column is represented with a `TEXT` type affinity.

All columns are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `name` column has an additional `UNIQUE` constraint to ensure that Weapon names are not repeated. The `type` column has an additional constraint to check if its value is either `boon` or `keepsake`.

### Relationships

The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](diagram.jpg)

As detailed by the diagram:

* One Weapon can have 1 to many Aspects, since each Weapon will always have a default Aspect when first unlocked in game. Each Aspect can only belong to one Weapon. It is assumed that Aspects are all unique.
* An Aspect can have 1 to many unlock methods, since each rank of an Aspect will have different unlock methods and requirements. Each unlock method can only belong to one Weapon Aspect.
* An NPC can provide 1 to many Boons or Keepsakes, since some NPCs can provide both Boons and Keepsakes, while others only provide Boons. Each Boon or Keepsake can belong to 1 to many NPCs.

## Optimizations

As shown by the typical queries in `queries.sql`, it is common for users of the database to access Weapons, Aspects, NPCs, and Boons/Keepsakes by name. For that reason, indexes are created on the `name` columns in each table to speed the identification of each Weapon, Aspect, NPC, or Boon/Keepsake.

## Limitations

The current schema does not provide information on where to obtain materials mentioned in `aspect_unlock`. Additionally, the materials are all represented by a single `TEXT` type column. Since there are many materials in Hades II, it would be difficult to represent how much of each material each Aspect rank requires, since that would require `aspect_unlock` to have a column for each material.
