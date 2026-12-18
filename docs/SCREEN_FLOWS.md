# SCREEN FLOWS
## Deep Dive

**Project Name:** Deep Dive
**Target Game:** Original Subnautica
**Platform:** Web Application
**Navigation Style:** Map-Centered Interface

---

## 1. Screen Overview

Deep Dive will use a map-centered interface. The interactive map is the primary workspace, while search, filters, coordinate input, and selected-location details are accessible through supporting panels.

The application will contain the following main screens and interfaces:

1. Main Map Screen
2. Coordinate Locator
3. Resource Search
4. Creature Search
5. Location Explorer
6. Selected Location Details
7. Custom Marker Editor

These interfaces will work together without requiring users to navigate through unnecessary pages.

## 2. Route Map and Navigation Hierarchy

```text
DEEP DIVE
   |
   v
MAIN MAP SCREEN
   |
   |---- COORDINATE LOCATOR
   |        |
   |        |---- Enter Coordinates
   |        |---- Locate Player
   |        |---- View Player Position
   |
   |---- SEARCH AND FILTERS
   |        |
   |        |---- Resources
   |        |---- Creatures
   |        |---- Wrecks and Lifepods
   |        |---- Biomes
   |
   |---- MAP INTERACTION
   |        |
   |        |---- Select Map Marker
   |        |---- Inspect Location
   |        |---- Create Custom Marker
   |
   |---- LOCATION DETAILS
   |        |
   |        |---- View Information
   |        |---- View Coordinates
   |        |---- View Accuracy
   |
   |---- CUSTOM MARKERS
            |
            |---- Create
            |---- Edit
            |---- Delete
```

## 3. Screen Specifications

### 3.1 Main Map Screen

**Route:** `/`

**Purpose:** Serve as the primary workspace for map exploration and navigation.

**Main Components:**
- Application header
- Interactive map
- Coordinate locator panel
- Search panel
- Category filters
- Selected-location details panel
- Custom marker controls
- Map zoom controls

**User Actions:**
- Pan and zoom the map.
- Search for game information.
- Toggle map marker categories.
- Enter coordinates.
- Select existing markers.
- Create custom markers.
- Inspect location information.

**Expected Behavior:**

The map loads when the application starts. Available game data is retrieved from the backend and displayed using the appropriate marker categories.

The initial version uses a neutral placeholder grid until the map image and coordinate calibration are ready.

### 3.2 Coordinate Locator

**Route:** `/`
**Interface:** Coordinate locator panel.

**Purpose:** Locate the player's position using in-game coordinates.

**Components:**
- X coordinate input
- Y coordinate input
- Z coordinate input
- Locate button
- Clear button
- Coordinate tuple input support
- Player position indicator
- Biome information
- Depth information
- Nearby points of interest

**User Actions:**
1. Enter X, Y, and Z coordinates individually or paste a coordinate tuple.
2. Select Locate.
3. Review the player's position on the map.
4. Inspect the detected biome and available depth information.
5. View nearby points of interest.

**Expected Behavior:**

The system validates the coordinates before calculating the map position.

If the coordinates are invalid, the application displays a validation message.

If the map has not been calibrated, the application must clearly indicate that the displayed position is approximate or unavailable.

### 3.3 Resource Search

**Route:** `/`
**Interface:** Resource search panel.

**Purpose:** Find resources and their known spawn areas.

**Components:**
- Resource search input
- Resource category filter
- Biome filter
- Depth filter
- Search results
- Resource markers

**User Actions:**
1. Enter a resource name.
2. Apply available filters.
3. Review matching resources.
4. Select a resource.
5. Inspect its known spawn areas on the map.

**Expected Behavior:**

Search results display matching resources and available spawn information.

Selecting a resource displays its known locations. Approximate spawn areas must be distinguished from confirmed individual locations.

### 3.4 Creature Search

**Route:** `/`
**Interface:** Creature search panel.

**Purpose:** Find creatures and explore their known habitats.

**Components:**
- Creature search input
- Creature category filter
- Danger level filter
- Biome filter
- Depth filter
- Search results
- Creature habitat markers

**User Actions:**
1. Search for a creature.
2. Apply available filters.
3. Select a creature.
4. View its information.
5. Inspect its known habitats.

**Expected Behavior:**

The system displays available creature information and known habitats.

Habitat markers represent areas where creatures may appear, not necessarily the exact position of individual creatures.

### 3.5 Location Explorer

**Route:** `/`
**Interface:** Location category panel.

**Purpose:** Explore important points of interest.

**Components:**
- Location search input
- Location category filter
- Biome filter
- Location results
- Location markers

**Supported Categories:**
- Lifepods
- Wrecks
- Landmarks
- Other points of interest

**User Actions:**
1. Select a location category.
2. Search for a specific location.
3. Select a result.
4. View its map position and details.

**Expected Behavior:**

The map displays the selected category's available locations.

Selecting a location opens its details panel and centers the map on its position when coordinates are available.

### 3.6 Selected Location Details

**Route:** `/`
**Interface:** Details panel.

**Purpose:** Display information about a selected map marker or search result.

**Components:**
- Location name
- Description
- Category
- Coordinates
- Biome
- Depth
- Accuracy classification
- Data source
- Close button

**User Actions:**
- View location information.
- Navigate to its map position.
- Close the details panel.
- Inspect source information where available.

**Expected Behavior:**

The details panel updates according to the selected marker.

Unavailable information must be displayed as unavailable rather than fabricated.

Accuracy classifications must remain visible.

### 3.7 Custom Marker Editor

**Route:** `/`
**Interface:** Marker creation and editing panel.

**Purpose:** Allow players to save personal points of interest.

**Components:**
- Marker name input
- Description input
- Icon selector
- Color selector
- Save button
- Cancel button
- Delete button when editing

**User Actions:**

Creating a marker:
1. Click an available map location.
2. Open the marker editor.
3. Enter a name.
4. Add an optional description.
5. Select an icon and color.
6. Save the marker.

Editing a marker:
1. Select an existing custom marker.
2. Open the editor.
3. Modify its information.
4. Save the changes.

Deleting a marker:
1. Select an existing custom marker.
2. Select Delete.
3. Confirm deletion.
4. Remove the marker from the map and localStorage.

**Expected Behavior:**

Custom markers are saved in browser localStorage and restored when the application is reopened.

Custom markers must remain visually distinguishable from official game locations.

---

## 4. Main User Flows

### 4.1 Locate Player Using Coordinates

```text
OPEN APPLICATION
       |
       v
MAIN MAP SCREEN
       |
       v
OPEN COORDINATE LOCATOR
       |
       v
ENTER X, Y, Z
       |
       v
VALIDATE INPUT
       |
       v
ARE COORDINATES VALID?
       |
   +---+---+
   |       |
  NO      YES
   |       |
   v       v
DISPLAY  CONVERT GAME
ERROR    COORDINATES
           |
           v
      UPDATE MAP
           |
           v
      DISPLAY PLAYER
        POSITION
           |
           v
      SHOW AVAILABLE
      BIOME, DEPTH,
      AND NEARBY POIs
```

### 4.2 Search for a Resource

```text
OPEN RESOURCE SEARCH
          |
          v
ENTER RESOURCE NAME
          |
          v
APPLY FILTERS
          |
          v
DISPLAY RESULTS
          |
          v
SELECT RESOURCE
          |
          v
DISPLAY SPAWN AREAS
          |
          v
INSPECT MAP MARKERS
```

### 4.3 Search for a Creature

```text
OPEN CREATURE SEARCH
          |
          v
ENTER CREATURE NAME
          |
          v
APPLY FILTERS
          |
          v
DISPLAY RESULTS
          |
          v
SELECT CREATURE
          |
          v
DISPLAY CREATURE DETAILS
          |
          v
SHOW KNOWN HABITATS
```

### 4.4 Explore Wrecks and Lifepods

```text
OPEN LOCATION EXPLORER
          |
          v
SELECT CATEGORY
          |
          v
DISPLAY LOCATIONS
          |
          v
SELECT LOCATION
          |
          v
OPEN DETAILS PANEL
          |
          v
INSPECT MAP POSITION
```

### 4.5 Create a Custom Marker

```text
CLICK MAP
    |
    v
OPEN MARKER EDITOR
    |
    v
ENTER MARKER DETAILS
    |
    v
VALIDATE INPUT
    |
    v
SAVE MARKER
    |
    v
UPDATE MAP
    |
    v
SAVE TO LOCALSTORAGE
```

### 4.6 Edit or Delete a Custom Marker

```text
SELECT CUSTOM MARKER
          |
          v
OPEN MARKER DETAILS
          |
          v
SELECT ACTION
      /       \
     v         v
   EDIT      DELETE
     |         |
     v         v
UPDATE      CONFIRM
DETAILS     DELETION
     |         |
     v         v
SAVE        REMOVE FROM
CHANGES     MAP AND STORAGE
```

---

## 5. Responsive Navigation

### Desktop

The desktop layout will prioritize the interactive map.

Proposed arrangement:
- Left panel: Search, categories, and filters.
- Center: Interactive map.
- Right panel: Selected-location details.
- Top or overlay panel: Coordinate locator.

Panels may be collapsible to maximize map visibility.

### Tablet

The interface will use collapsible side panels.

The map remains the primary workspace, while search and details panels can be opened as needed.

### Mobile

The interface will prioritize the map and use compact expandable panels or bottom sheets.

The coordinate locator, search, and selected-location details must remain accessible without overwhelming the available screen space.

---

## 6. Navigation and Interaction Rules

1. The main map screen is the default entry point.
2. Search results must not require navigating away from the map.
3. Selecting a result must update the selected-location details.
4. Selecting a location with valid coordinates should center the map on it.
5. The map must retain its current position when panels open or close.
6. Closing the details panel must not remove the selected marker.
7. Custom markers must remain separate from official game data.
8. Invalid coordinate input must not update the player marker.
9. Unavailable location data must be clearly identified.
10. All major interactions must be usable on desktop, tablet, and mobile.

---

## 7. Future Navigation Considerations

The following interfaces may be introduced in future versions:

- User account and authentication screens.
- Cloud-synchronized custom markers.
- Community-submitted locations.
- Saved map configurations.
- Additional game support.

These are not part of the initial implementation.

---

**Document Status:** Initial Screen Flows
**Project:** Deep Dive
