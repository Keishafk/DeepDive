# SYSTEM DESIGN
## Deep Dive

**Project Name:** Deep Dive  
**Target Game:** Original Subnautica  
**System Architecture:** Client-Server Architecture  
**Database:** PostgreSQL  
**ORM:** Prisma  
**API Architecture:** REST

---

## 1. System Overview

Deep Dive is a web-based map locator designed for the original Subnautica.

The system allows players to enter their in-game coordinates and view their approximate position on an interactive map. Players can also explore resources, creatures, wrecks, lifepods, and biomes.

The application consists of three main layers:

1. **Frontend:** Displays the map, handles user interactions, and manages custom markers.
2. **Backend:** Processes API requests, validates data, and communicates with the database.
3. **Database:** Stores structured game information and location records.

The system will distinguish exact, approximate, and regional information. It will also retain source information to make game data traceable.

## 2. Real-World Workflow and Digitized Workflow

### 2.1 Real-World Workflow

In the original game, players explore Planet 4546B to discover resources, creatures, wrecks, lifepods, and other points of interest.

Players may use the game's debug information to obtain their current world coordinates.

When looking for a specific location, players generally need to:
- Obtain their current coordinates.
- Consult an external map or reference.
- Search for the desired resource or location.
- Estimate the distance and direction.
- Navigate through the game world.

### 2.2 Digitized Workflow

Deep Dive centralizes these activities into one application.

1. The player opens Deep Dive.
2. The application loads the interactive map.
3. The player enters their in-game coordinates.
4. The system converts the coordinates into map positions.
5. The map displays the player's position.
6. The player searches for resources, creatures, or important locations.
7. The player selects a result to view its information.
8. The player can create personal markers for locations they want to remember.

## 3. Technology and Architecture

### 3.1 Frontend

**Technologies:** HTML, CSS, Vanilla JavaScript, Leaflet.js

Responsibilities:
- Render the application interface.
- Display the interactive map.
- Accept and validate coordinates.
- Convert game coordinates into map coordinates.
- Display game data and location markers.
- Handle search and filtering.
- Manage personal markers through localStorage.

### 3.2 Backend

**Technologies:** Node.js and Express.js

Responsibilities:
- Expose REST API endpoints.
- Validate incoming requests.
- Retrieve game data.
- Apply search and filtering conditions.
- Handle database operations through Prisma.
- Return consistent responses and errors.

### 3.3 Database

**Technology:** PostgreSQL

Responsibilities:
- Store resources and their spawn locations.
- Store creatures and their known habitats.
- Store important locations.
- Store biome information.
- Maintain source and accuracy information.

### 3.4 System Architecture Flow

```text
              PLAYER
                 |
                 v
       +-------------------+
       |     FRONTEND      |
       |                   |
       | HTML / CSS / JS   |
       |     Leaflet       |
       +-------------------+
                 |
            REST API
                 |
                 v
       +-------------------+
       |      BACKEND      |
       |                   |
       | Node.js/Express   |
       | Controllers       |
       | Services          |
       +-------------------+
                 |
              Prisma
                 |
                 v
       +-------------------+
       |     DATABASE      |
       |                   |
       |   PostgreSQL      |
       +-------------------+
```

Custom markers are initially stored in browser localStorage and do not require backend communication.

---

## 4. Database Design

The database will use relational tables with primary keys, foreign keys, and indexes.

### 4.1 Entity Relationship Overview

```text
BIOMES
  |
  |------ RESOURCE_SPAWNS ------ RESOURCES
  |
  |------ CREATURE_HABITATS ---- CREATURES
  |
  |------ LOCATIONS

DATA_SOURCES
  |
  |------ RESOURCE_SPAWNS
  |
  |------ CREATURE_HABITATS
  |
  |------ LOCATIONS
```

Relationships:

- One biome can contain multiple resource spawn records.
- One resource can have multiple spawn records.
- One biome can contain multiple creature habitat records.
- One creature can have multiple habitat records.
- One biome can contain multiple important locations.
- One data source can support multiple location and habitat records.
- A resource or creature may exist without a known spawn location.

### 4.2 Database Tables

#### A. `biomes`

Stores information about the different environments in Subnautica.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(100) | Unique, Not Null |
| description | TEXT | Nullable |
| minDepth | INTEGER | Nullable |
| maxDepth | INTEGER | Nullable |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

#### B. `resources`

Stores information about collectible and usable materials.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(150) | Unique, Not Null |
| description | TEXT | Nullable |
| category | VARCHAR(100) | Not Null |
| image | TEXT | Nullable |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

#### C. `resource_spawns`

Stores known resource spawn areas and their coordinates.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| resourceId | INTEGER | Foreign Key |
| biomeId | INTEGER | Foreign Key, Nullable |
| sourceId | INTEGER | Foreign Key, Nullable |
| x | DOUBLE PRECISION | Nullable |
| y | DOUBLE PRECISION | Nullable |
| z | DOUBLE PRECISION | Nullable |
| spawnType | VARCHAR(50) | Not Null |
| accuracy | VARCHAR(30) | Not Null |
| notes | TEXT | Nullable |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

`spawnType` distinguishes how a resource appears, such as an individual pickup, a deposit, or a general spawn area.

A spawn record may represent a region rather than a single exact coordinate. Therefore, coordinates may be nullable when only the biome or region is known.

#### D. `creatures`

Stores information about Subnautica creatures.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(150) | Unique, Not Null |
| description | TEXT | Nullable |
| category | VARCHAR(100) | Not Null |
| dangerLevel | VARCHAR(30) | Nullable |
| behavior | TEXT | Nullable |
| image | TEXT | Nullable |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

#### E. `creature_habitats`

Stores known creature habitats and approximate spawn areas.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| creatureId | INTEGER | Foreign Key |
| biomeId | INTEGER | Foreign Key, Nullable |
| sourceId | INTEGER | Foreign Key, Nullable |
| x | DOUBLE PRECISION | Nullable |
| y | DOUBLE PRECISION | Nullable |
| z | DOUBLE PRECISION | Nullable |
| minDepth | INTEGER | Nullable |
| maxDepth | INTEGER | Nullable |
| accuracy | VARCHAR(30) | Not Null |
| notes | TEXT | Nullable |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

Creature habitats describe known areas where a creature may appear. They do not necessarily identify the exact position of an individual creature.

#### F. `locations`

Stores important points of interest, including wrecks, lifepods, and other notable locations.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(150) | Not Null |
| description | TEXT | Nullable |
| category | VARCHAR(50) | Not Null |
| biomeId | INTEGER | Foreign Key, Nullable |
| sourceId | INTEGER | Foreign Key, Nullable |
| x | DOUBLE PRECISION | Nullable |
| y | DOUBLE PRECISION | Nullable |
| z | DOUBLE PRECISION | Nullable |
| depth | INTEGER | Nullable |
| accuracy | VARCHAR(30) | Not Null |
| createdAt | TIMESTAMP | Not Null |
| updatedAt | TIMESTAMP | Not Null |

The `category` field distinguishes lifepods, wrecks, and other points of interest.

#### G. `data_sources`

Stores references used to verify game information.

| Column | Type | Constraints |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(150) | Not Null |
| url | TEXT | Nullable |
| description | TEXT | Nullable |
| accessedAt | TIMESTAMP | Nullable |
| createdAt | TIMESTAMP | Not Null |

This table helps identify where game information originated.

A source record does not automatically guarantee accuracy. Individual records must still be reviewed and assigned an appropriate accuracy level.

---

## 5. Data Types and Enumerations

The following values will be used to standardize database records.

### 5.1 Location Accuracy

| Value | Meaning |
|---|---|
| EXACT | Confirmed specific coordinates |
| APPROXIMATE | Estimated coordinates or location |
| REGION | Only a general area or biome is known |

### 5.2 Resource Spawn Types

| Value | Meaning |
|---|---|
| PICKUP | Individual collectible item |
| DEPOSIT | Resource deposit or node |
| AREA | General resource spawn area |

### 5.3 Location Categories

| Value | Meaning |
|---|---|
| LIFEPOD | Lifepod location |
| WRECK | Aurora wreck or debris |
| LANDMARK | Other notable location |
| OTHER | Additional points of interest |

These values will be implemented using enums or validated string values in the backend.

---

## 6. Coordinate System and Map Calibration

### 6.1 In-Game Coordinates

Deep Dive will accept three coordinates:

- **X:** Horizontal world position.
- **Y:** Vertical world position.
- **Z:** Horizontal world position.

The X and Z coordinates determine the player's horizontal position on the map.

The Y coordinate represents the player's vertical position and is used when determining vertical position and depth-related information.

### 6.2 Coordinate Input

The application will support:

1. Individual X, Y, and Z input fields.
2. Pasted coordinate tuples.
3. Input validation before map updates.

Invalid or incomplete coordinates must not update the player marker.

### 6.3 Coordinate-to-Map Transformation

The application must transform game coordinates into map coordinates before displaying the player's position.

The transformation will account for:
- Map image dimensions.
- Game coordinate reference points.
- Map orientation.
- Coordinate scale.
- Map boundaries.

The transformation must be based on verified reference landmarks.

A configuration-based approach will be used so the map image and calibration values can be replaced without rewriting the coordinate logic.

### 6.4 Initial Map

The first implementation will use a neutral placeholder grid.

A calibrated Subnautica map image will be integrated once a suitable map and reference landmarks are available.

Until calibration is complete, the application must not claim that the displayed position is an accurate real-world map location.

### 6.5 Calibration Validation

Calibration will be checked against multiple known locations.

The system should:
- Compare expected and calculated map positions.
- Detect incorrect orientation or scale.
- Measure positional error.
- Identify coordinates outside the supported map bounds.
- Allow calibration values to be updated independently of other application modules.

### 6.6 Depth Handling

Depth must not be calculated by assuming that negative Y always equals positive depth.

The system will use a verified vertical reference or known depth values.

Where the vertical reference has not been verified, the application will display the raw Y coordinate instead of presenting an uncertain depth as confirmed.

---

## 7. Business Rules and System Invariants

### 7.1 Coordinate Rules

1. All three coordinates must be valid before locating the player.
2. Coordinates must be numeric.
3. The system must preserve the original game coordinates.
4. X and Z are used for horizontal map positioning.
5. Y is used for vertical and depth-related information.
6. Map positions must be calculated through the configured calibration.
7. Out-of-range positions must be handled without crashing the map.
8. Invalid input must produce a clear error message.

### 7.2 Resource Rules

1. Each resource must have a unique name.
2. A resource may have multiple spawn records.
3. Spawn records must identify their spawn type.
4. Unverified spawn areas must not be presented as exact locations.
5. A resource may exist without a known location.

### 7.3 Creature Rules

1. Each creature must have a unique name.
2. A creature may have multiple habitat records.
3. Habitat records may describe a biome rather than a specific coordinate.
4. Depth ranges must be valid when provided.
5. Habitat information must not be confused with the exact position of an individual creature.

### 7.4 Location Rules

1. Important locations must have a name and category.
2. Coordinates may be unavailable for regional records.
3. Location accuracy must be identified.
4. Known biome associations should be recorded.
5. Source information should be retained whenever available.

### 7.5 Custom Marker Rules

1. A custom marker must have a name.
2. A marker must have valid map coordinates.
3. Markers must be editable and removable.
4. Marker data must persist through browser localStorage.
5. Clearing browser storage may remove saved markers.
6. Custom markers must remain separate from official game data.

### 7.6 Search and Filtering Rules

1. Search must support resource and creature names.
2. Results may be filtered by biome.
3. Results may be filtered by depth where depth information exists.
4. Users must be able to toggle marker categories.
5. Filters must not modify the underlying database records.
6. Missing depth or biome information must not cause search failures.

---

## 8. Security and Data Consistency

### 8.1 Security

- Validate all incoming API requests.
- Use parameterized database queries through Prisma.
- Store database credentials in environment variables.
- Never expose `.env` files through Git.
- Restrict database access to the backend.
- Configure appropriate CORS rules.
- Use secure defaults for production configuration.

### 8.2 Data Consistency

- Use primary keys for all database entities.
- Use foreign keys for related records.
- Enforce unique constraints on resource, creature, and biome names.
- Use transactions for operations that modify multiple related records.
- Validate numeric coordinate values.
- Avoid duplicate location records.
- Preserve source information when updating records.

### 8.3 Authentication

The initial version will not require user accounts.

Personal markers will be stored locally in the browser.

Future authentication and cloud synchronization may be introduced without changing the fundamental game-data structure.

---

## 9. Error Handling and Edge Cases

| Scenario | Expected Behavior |
|---|---|
| Empty coordinate fields | Display validation error |
| Non-numeric coordinates | Reject input |
| Incomplete coordinate tuple | Reject input |
| Coordinates outside map bounds | Display an out-of-bounds warning |
| Uncalibrated map | Clearly indicate placeholder positioning |
| Missing location coordinates | Display regional information without an exact pin |
| Missing biome information | Display available information without a biome label |
| Unknown resource | Show no matching results |
| Unknown creature | Show no matching results |
| API unavailable | Display an appropriate connection error |
| Database unavailable | Return a server error without exposing credentials |
| Invalid custom marker | Reject marker creation |
| Missing localStorage data | Load an empty custom marker collection |
| Corrupted localStorage data | Handle the error and avoid application failure |
| Duplicate custom marker | Allow it only if the user intentionally creates it |

---

## 10. Data Verification and Maintenance

The initial dataset will contain a small selection of verified records.

Planned initial data:
- Lifepod 5.
- The other known lifepod locations.
- Aurora.
- Major biomes.
- A limited selection of resources.
- A limited selection of creatures.

Additional records may be imported or manually added using reliable community and wiki references.

Every location record should have an accuracy classification.

The system should distinguish:
- Fixed and confirmed locations.
- Approximate locations.
- General habitat or spawn regions.

Data must be reviewed before being included in the verified dataset.

---

## 11. Unresolved Domain Questions

The following details must be finalized before the related implementation begins:

1. Which Subnautica map image will be used?
2. Which known landmarks will serve as coordinate calibration points?
3. What coordinate transformation is required for the selected map?
4. What is the verified relationship between game Y coordinates and displayed depth?
5. Which data sources will be accepted for initial game information?
6. How will regional spawn areas be represented visually?
7. What distance calculation will be used for nearby points of interest?

These questions will be resolved through reference data verification and implementation testing.

---

## 12. Design Constraints

- The application targets the original Subnautica only.
- The map must remain usable on desktop and mobile screens.
- The frontend must not directly access PostgreSQL.
- Custom markers must remain independent of official game records.
- The coordinate transformation must be replaceable through configuration.
- The system must distinguish confirmed data from estimated data.
- The initial version must work without user authentication.

---

**Document Status:** Initial System Design  
**Project:** Deep Dive