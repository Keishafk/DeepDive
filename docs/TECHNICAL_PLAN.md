# TECHNICAL PLAN
## Deep Dive

**Project Name:** Deep Dive  
**Folder Name:** `DeepDive`  
**Project Type:** Web-based Subnautica Map Locator  
**Target Game:** Original Subnautica  
**Development Approach:** Spec-Driven Development (SDD)

---

## 1. Project Overview

Deep Dive is a web-based map locator for the original Subnautica. It allows players to locate themselves using in-game coordinates and explore important locations across Planet 4546B.

The system will provide a map interface with coordinate navigation, resource locations, creature habitats, wrecks, lifepods, biomes, and custom markers.

The primary feature is the Coordinate-to-Map Locator. Players can enter their in-game X, Y, and Z coordinates to identify their approximate position on the map and view relevant nearby information.

The system will distinguish verified locations from approximate locations to avoid presenting uncertain game data as exact information.

## 2. Technology Stack

| Component | Technology | Purpose |
|---|---|---|
| Frontend | HTML | Page structure |
| Styling | CSS | Responsive interface |
| Frontend Logic | Vanilla JavaScript | Application behavior |
| Map Library | Leaflet.js | Interactive map |
| Backend | Node.js | Server runtime |
| Backend Framework | Express.js | REST API |
| Database | PostgreSQL | Structured game data |
| ORM | Prisma | Database access and schema management |
| API Architecture | REST | Frontend-backend communication |
| Custom Marker Storage | localStorage | Save personal markers locally |
| Version Control | Git and GitHub | Source control |

## 3. System Architecture

The application follows a client-server architecture.

### Frontend

Responsible for:
- Displaying the interactive map.
- Accepting player coordinates.
- Converting game coordinates into map positions.
- Displaying resources, creatures, wrecks, lifepods, and biomes.
- Managing map filters.
- Creating and managing personal markers.
- Communicating with the backend API.

### Backend

Responsible for:
- Providing game information through REST endpoints.
- Retrieving and filtering database records.
- Validating incoming requests.
- Handling database operations.
- Returning consistent API responses.

### Database

Responsible for storing:
- Resource information and spawn locations.
- Creature information and habitat locations.
- Important locations such as wrecks and lifepods.
- Biome information.
- Location accuracy and source information.

Custom markers will initially be stored in browser localStorage rather than the database.

## 4. Proposed Directory Structure

```text
DeepDive/
│
├── client/
│   ├── index.html
│   │
│   ├── assets/
│   │   ├── images/
│   │   └── icons/
│   │
│   ├── css/
│   │   └── style.css
│   │
│   └── js/
│       ├── main.js
│       ├── map.js
│       ├── coordinates.js
│       ├── resources.js
│       ├── creatures.js
│       ├── locations.js
│       ├── biomes.js
│       ├── filters.js
│       └── markers.js
│
├── server/
│   ├── prisma/
│   │   └── schema.prisma
│   │
│   ├── src/
│   │   ├── routes/
│   │   ├── controllers/
│   │   ├── services/
│   │   ├── middleware/
│   │   └── app.js
│   │
│   ├── .env
│   └── package.json
│
├── docs/
│   ├── TECHNICAL_PLAN.md
│   ├── SYSTEM_DESIGN.md
│   ├── SCREEN_FLOWS.md
│   ├── design_guidelines.md
│   ├── API.md
│   └── CI_CD_ROADMAP.md
│
├── .gitignore
└── README.md
```

The directory structure may be adjusted when implementation details are finalized.

## 5. Design Patterns and Development Principles

The project will follow these principles:

- **Single Responsibility Principle:** Each module handles one primary responsibility.
- **Separation of Concerns:** Frontend, backend, database, and map logic remain separate.
- **DRY:** Avoid duplicating logic and shared functionality.
- **KISS:** Prefer simple solutions over unnecessary complexity.
- **Composition over Inheritance:** Build reusable functionality through independent modules.
- **Single Source of Truth:** Game information is maintained in the database rather than duplicated across frontend modules.
- **Secure Defaults:** Validate input and avoid exposing sensitive configuration.
- **Mobile-First Design:** Support smaller screens before expanding to desktop layouts.

## 6. Database Planning

The initial database will contain the following entities:

### Resources
Stores information about collectible and usable materials.

Proposed fields:
- `id`
- `name`
- `description`
- `category`
- `image`
- `createdAt`
- `updatedAt`

### Resource Spawns
Stores resource spawn areas and their coordinates.

Proposed fields:
- `id`
- `resourceId`
- `biomeId`
- `x`
- `y`
- `z`
- `spawnType`
- `accuracy`
- `notes`

### Creatures
Stores information about Subnautica creatures.

Proposed fields:
- `id`
- `name`
- `description`
- `category`
- `dangerLevel`
- `behavior`
- `image`
- `createdAt`
- `updatedAt`

### Creature Habitats
Stores known creature habitats and approximate spawn areas.

Proposed fields:
- `id`
- `creatureId`
- `biomeId`
- `minDepth`
- `maxDepth`
- `x`
- `y`
- `z`
- `accuracy`
- `notes`

### Locations
Stores important points of interest, including wrecks and lifepods.

Proposed fields:
- `id`
- `name`
- `description`
- `category`
- `biomeId`
- `x`
- `y`
- `z`
- `depth`
- `accuracy`
- `source`
- `createdAt`
- `updatedAt`

### Biomes
Stores information about the game's environments.

Proposed fields:
- `id`
- `name`
- `description`
- `minDepth`
- `maxDepth`

Foreign keys will connect resource spawns and creature habitats to their corresponding records and biomes. Locations will reference their associated biome where known.

The complete schema, column types, relationships, and indexes will be specified in `SYSTEM_DESIGN.md`.

## 7. Data Flow and State Management

### Coordinate Locator

1. The player enters X, Y, and Z coordinates.
2. The frontend validates the input.
3. The coordinate module converts the game coordinates into map coordinates using the calibrated transformation.
4. The map updates its center and displays the player marker.
5. The application identifies the approximate biome.
6. Nearby points of interest are retrieved and displayed.

### Map Exploration

1. The map loads its base layer.
2. The frontend requests relevant data from the backend.
3. The backend retrieves records from PostgreSQL through Prisma.
4. The API returns structured data.
5. The frontend displays the corresponding map markers.
6. Filters update which markers are visible.

### Custom Markers

1. The player clicks a map location.
2. A marker creation interface appears.
3. The player enters its name, description, icon, and color.
4. The marker is saved to localStorage.
5. Saved markers are loaded again when the application is reopened.

Custom markers will remain browser-specific during the initial version. They will not automatically synchronize between devices.

## 8. Implementation Backlog

### Phase 0: Project Foundation
- Create the project repository and directory structure.
- Initialize Git.
- Configure `.gitignore`.
- Initialize frontend and backend packages.
- Establish the initial development environment.

### Phase 1: Documentation and System Design
- Complete `TECHNICAL_PLAN.md`.
- Complete `SYSTEM_DESIGN.md`.
- Complete `SCREEN_FLOWS.md`.
- Complete `design_guidelines.md`.
- Complete `API.md`.
- Complete `CI_CD_ROADMAP.md`.

### Phase 2: Backend Foundation
- Configure Express.
- Configure PostgreSQL.
- Initialize Prisma.
- Create database models.
- Implement initial REST endpoints.
- Add request validation and error handling.

### Phase 3: Frontend Foundation
- Create the main page.
- Implement the responsive layout.
- Integrate Leaflet.js.
- Display the placeholder map grid.
- Implement map navigation and controls.

### Phase 4: Coordinate-to-Map Locator
- Implement coordinate input.
- Support individual coordinate fields.
- Support pasted coordinate tuples.
- Validate coordinate values.
- Implement the calibrated coordinate transformation.
- Display the player's map position.
- Display approximate biome and depth information.
- Display nearby points of interest.

### Phase 5: Game Data and Search
- Implement resource search and filters.
- Implement creature search and filters.
- Implement wreck and lifepod locations.
- Implement biome information.
- Add location accuracy labels and source information.

### Phase 6: Custom Markers
- Implement map-click marker creation.
- Add marker customization.
- Implement editing and deletion.
- Save and restore markers through localStorage.

### Phase 7: Testing and Refinement
- Test coordinate conversion.
- Test map interactions.
- Test API endpoints.
- Test database relationships.
- Test local marker persistence.
- Test responsive layouts.
- Fix identified bugs.

### Phase 8: Deployment Preparation
- Prepare production configuration.
- Configure environment variables.
- Prepare Docker configuration.
- Establish CI/CD workflow.
- Document deployment procedures.

## 9. Testing Strategy

### Frontend Testing
- Validate coordinate input.
- Test coordinate conversion against known reference points.
- Test map zooming and panning.
- Test marker creation, editing, and deletion.
- Test search and filtering.
- Test localStorage persistence.
- Test responsive behavior.

### Backend Testing
- Test API endpoints.
- Test request validation.
- Test missing and invalid records.
- Test database relationships.
- Test error responses.

### Integration Testing
- Verify frontend-to-backend communication.
- Verify database retrieval.
- Verify map marker rendering.
- Verify coordinate locator behavior.
- Verify consistency between filtered results and displayed markers.

### Data Accuracy Testing
- Compare coordinates against verified in-game reference locations.
- Check whether approximate locations are clearly labeled.
- Verify data sources.
- Record known coordinate transformation errors.

## 10. Deployment and Packaging

The initial development environment will run locally.

The frontend and backend will be configured separately to support independent development and testing.

The deployment plan will eventually include:
- Docker-based environment setup.
- PostgreSQL service configuration.
- Environment variable management.
- Production build configuration.
- GitHub Actions automation.
- Staging and production deployment procedures.

Detailed deployment requirements will be documented in `CI_CD_ROADMAP.md`.

## 11. Assumptions and Out of Scope

### Assumptions
- The application targets the original Subnautica only.
- Players can obtain their coordinates through the game's debug information.
- Initial game data will be manually verified.
- A calibrated map image will be supplied or selected later.
- The system will support approximate locations where exact coordinates are unavailable.

### Out of Scope for the Initial Version
- Subnautica: Below Zero.
- Live integration with the running game.
- Automatic coordinate detection from gameplay.
- Multiplayer features.
- User accounts and authentication.
- Cloud synchronization of custom markers.
- Community-submitted data management.
- Mobile native applications.

These features may be considered in future versions.

---

**Document Status:** Initial Technical Plan  
**Project:** Deep Dive