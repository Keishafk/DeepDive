# DESIGN GUIDELINES
## Deep Dive

**Project Name:** Deep Dive
**Target Game:** Original Subnautica
**Platform:** Web Application
**Design Approach:** Dark, Ocean-Inspired Interface
**Layout Approach:** Map-Centered, Responsive Design

---

## 1. Design Overview

Deep Dive will use a dark, ocean-inspired visual design based on the underwater environment of Subnautica.

The interface will prioritize readability, map visibility, and efficient navigation.

The interactive map will serve as the main workspace. Supporting panels will provide access to coordinates, search, filters, location details, and custom markers.

The design must remain functional across desktop, tablet, and mobile screens.

## 2. Design Principles

### 2.1 Map-First Design

The map is the primary element of the application.

Supporting panels must not unnecessarily obstruct the map.

### 2.2 Visual Consistency

Colors, spacing, typography, buttons, inputs, and panels must follow shared design tokens.

### 2.3 Readability

Text and important controls must remain readable against dark backgrounds.

### 2.4 Clear Information Hierarchy

Important information such as player coordinates, location names, depth, and accuracy classifications must be easy to identify.

### 2.5 Responsive Layout

The interface must adapt to different screen sizes without removing essential functionality.

### 2.6 Accessible Interaction

Controls must support keyboard navigation, visible focus states, sufficient contrast, and meaningful labels.

---

## 3. Color Palette

The application will use a dark underwater-inspired palette.

### 3.1 Primary Colors

| Token | Hex Value | Purpose |
|---|---|---|
| `--color-background` | `#071318` | Main application background |
| `--color-surface` | `#10232A` | Panels and cards |
| `--color-surface-raised` | `#18313A` | Elevated panels and interactive surfaces |
| `--color-border` | `#29434C` | Borders and separators |
| `--color-primary` | `#16B8A6` | Primary actions and active elements |
| `--color-primary-hover` | `#119889` | Primary hover state |
| `--color-secondary` | `#4B8290` | Secondary actions |
| `--color-text` | `#E8F3F4` | Primary text |
| `--color-text-muted` | `#9AB0B5` | Secondary text |
| `--color-danger` | `#EF6464` | Errors and dangerous actions |
| `--color-warning` | `#E7B85C` | Warnings and approximate data |
| `--color-success` | `#63C995` | Confirmed successful actions |

### 3.2 Color Usage Rules

- Background colors must provide sufficient contrast.
- Primary color is reserved for important actions and active interface elements.
- Secondary colors must not compete with primary actions.
- Danger colors indicate destructive actions or errors.
- Warning colors identify uncertain or approximate information.
- Success colors indicate successful operations.
- Text must remain readable on all surfaces.

### 3.3 Accuracy Indicators

Location accuracy must be communicated through both text and color.

| Accuracy | Display Label | Suggested Color |
|---|---|---|
| EXACT | Verified | Success |
| APPROXIMATE | Approximate | Warning |
| REGION | Regional | Secondary |

Color must never be the only indicator of accuracy.

---

## 4. Typography

The interface will use a clean sans-serif typeface.

### 4.1 Font Family

Preferred font stack:

```css
font-family:
  Inter,
  "Segoe UI",
  Roboto,
  Arial,
  sans-serif;
```

Inter may be loaded locally or through a font provider if licensing and availability permit.

### 4.2 Typography Scale

| Element | Size | Weight |
|---|---|---|
| Main Heading | 28px | 700 |
| Section Heading | 20px | 600 |
| Panel Heading | 16px | 600 |
| Body Text | 14px | 400 |
| Secondary Text | 12px | 400 |
| Button Text | 14px | 600 |
| Coordinate Values | 14px | 500 |

Typography must remain readable on smaller screens.

---

## 5. Spacing and Layout

The application will use a consistent spacing scale based on multiples of four.

### 5.1 Spacing Tokens

| Token | Value |
|---|---|
| `--space-1` | 4px |
| `--space-2` | 8px |
| `--space-3` | 12px |
| `--space-4` | 16px |
| `--space-5` | 20px |
| `--space-6` | 24px |
| `--space-8` | 32px |
| `--space-10` | 40px |

### 5.2 Border Radius

| Token | Value |
|---|---|
| `--radius-small` | 6px |
| `--radius-medium` | 10px |
| `--radius-large` | 14px |
| `--radius-full` | 999px |

### 5.3 Layout Structure

Desktop:

- Header across the top.
- Search and filter panel on the left.
- Interactive map in the center.
- Details panel on the right.
- Coordinate locator positioned prominently above or within the map workspace.

Tablet:

- Header across the top.
- Map as the main workspace.
- Search and details panels collapsible.
- Coordinate locator accessible through a compact panel.

Mobile:

- Compact header.
- Full-width map.
- Search and filters inside expandable panels or bottom sheets.
- Location details inside a bottom sheet.
- Coordinate inputs arranged vertically or in compact rows.

### 5.4 Responsive Breakpoints

| Breakpoint | Width | Layout |
|---|---|---|
| Mobile | Below 640px | Single-column interface |
| Tablet | 640px to 1023px | Collapsible panels |
| Desktop | 1024px and above | Multi-panel map workspace |

Breakpoints should be adjusted where actual content requires them.

---

## 6. Component Guidelines

### 6.1 Header

The header will contain:
- Application name and logo.
- Main navigation or category access.
- Optional utility controls.

It must remain compact and must not consume excessive map space.

### 6.2 Panels

Panels will use the shared surface colors.

Each panel must have:
- A clear heading.
- Consistent padding.
- Appropriate spacing.
- A visible border or separation from the background.

Panels should be collapsible where necessary.

### 6.3 Buttons

Primary buttons:
- Use the primary color.
- Have readable text.
- Provide hover, active, and focus states.

Secondary buttons:
- Use the secondary surface or border treatment.
- Must remain visually distinct from primary actions.

Danger buttons:
- Use the danger color.
- Must be reserved for destructive operations such as deleting markers.

Disabled buttons:
- Must have an identifiable disabled appearance.
- Must not appear interactive.

### 6.4 Input Fields

Input fields will be used for:
- Coordinates.
- Search terms.
- Custom marker names.
- Custom marker descriptions.

Input requirements:
- Visible labels.
- Clear placeholder text where appropriate.
- Consistent height and spacing.
- Visible focus states.
- Validation messages for invalid values.

### 6.5 Search Results

Each result should display relevant information without unnecessary visual clutter.

Results may include:
- Name.
- Category.
- Biome.
- Depth.
- Accuracy classification.

Selecting a result must clearly identify the selected item and update the map or details panel.

### 6.6 Location Details

The details panel should display:
- Location name.
- Description.
- Category.
- Coordinates.
- Biome.
- Depth.
- Accuracy.
- Source information.

Unavailable information must not be replaced with fabricated values.

### 6.7 Map Markers

Map markers must be visually distinguishable by category.

Suggested marker categories:

| Category | Visual Treatment |
|---|---|
| Player | Distinct highlighted marker |
| Resources | Resource-specific icon |
| Creatures | Creature-specific icon |
| Wrecks | Wreck icon |
| Lifepods | Lifepod icon |
| Custom Markers | User-selected icon and color |

Marker icons should remain recognizable at different zoom levels.

A selected marker should have a clear visual state.

### 6.8 Coordinate Locator

The coordinate locator must make X, Y, and Z inputs easy to identify.

It should display:
- Coordinate input fields.
- Locate action.
- Validation messages.
- Player position status.
- Available biome and depth information.

The locator must clearly indicate when map calibration is incomplete.

### 6.9 Custom Marker Editor

The editor should contain:
- Name field.
- Optional description field.
- Icon selection.
- Color selection.
- Save and cancel actions.
- Delete action when editing an existing marker.

Destructive actions should require confirmation.

---

## 7. Map Design Guidelines

The map is the central visual element.

### 7.1 Initial Map

The initial version will use a neutral placeholder grid.

The placeholder must:
- Support pan and zoom.
- Display player and location markers.
- Provide a consistent coordinate workspace.
- Clearly indicate that it is not a calibrated Subnautica map.

### 7.2 Future Map Image

Once a suitable map image is available, it will be integrated through Leaflet's image overlay functionality.

The map configuration must support:
- Image dimensions.
- Coordinate reference points.
- Orientation.
- Scale.
- Map bounds.

### 7.3 Map Controls

Map controls should include:
- Zoom in.
- Zoom out.
- Return to player position.
- Marker category visibility.
- Optional map reset.

### 7.4 Marker Interaction

Users must be able to:
- Select markers.
- Inspect marker details.
- Create custom markers through map interaction.
- Distinguish official game data from personal markers.

---

## 8. Animation and Interaction

Animations should be subtle and functional.

Acceptable interactions:
- Button hover transitions.
- Panel opening and closing.
- Selected marker highlighting.
- Loading indicators.
- Small feedback animations.

Animations must not interfere with map interaction or accessibility.

Respect the user's reduced-motion system preference.

---

## 9. Accessibility Guidelines

The application must follow practical WCAG accessibility principles.

### 9.1 Keyboard Navigation

- All interactive controls must be keyboard accessible.
- Focus order must follow the visual and logical interface structure.
- Focus indicators must remain visible.
- Users must be able to open and close panels using keyboard controls.

### 9.2 Color Contrast

- Text must have sufficient contrast against its background.
- Important controls must remain identifiable.
- Accuracy classifications must include text labels, not color alone.

### 9.3 Labels and Screen Readers

- Inputs must have associated labels.
- Buttons must have meaningful names.
- Icons must have accessible labels when they communicate information.
- Decorative icons should not create unnecessary screen-reader output.
- Map markers must provide accessible descriptions or an equivalent searchable list of locations.

### 9.4 Responsive Accessibility

- Controls must remain usable on touchscreens.
- Interactive targets should generally be at least 44 by 44 CSS pixels.
- Text must remain readable without horizontal scrolling.
- Essential information must not depend exclusively on hover interactions.

### 9.5 Motion

- Respect `prefers-reduced-motion`.
- Avoid unnecessary flashing or rapid animations.
- Provide clear feedback without relying exclusively on animation.

---

## 10. CSS Design Tokens

The following CSS variables will serve as the initial design system.

```css
:root {
  /* Colors */
  --color-background: #071318;
  --color-surface: #10232A;
  --color-surface-raised: #18313A;
  --color-border: #29434C;

  --color-primary: #16B8A6;
  --color-primary-hover: #119889;
  --color-secondary: #4B8290;

  --color-text: #E8F3F4;
  --color-text-muted: #9AB0B5;

  --color-danger: #EF6464;
  --color-warning: #E7B85C;
  --color-success: #63C995;

  /* Typography */
  --font-family:
    Inter,
    "Segoe UI",
    Roboto,
    Arial,
    sans-serif;

  --font-size-small: 12px;
  --font-size-body: 14px;
  --font-size-subheading: 20px;
  --font-size-heading: 28px;

  /* Spacing */
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-5: 20px;
  --space-6: 24px;
  --space-8: 32px;
  --space-10: 40px;

  /* Border Radius */
  --radius-small: 6px;
  --radius-medium: 10px;
  --radius-large: 14px;
  --radius-full: 999px;

  /* Layout */
  --header-height: 64px;
  --sidebar-width: 280px;
  --details-width: 320px;
}
```

These tokens may be adjusted during implementation, but shared design values should be maintained centrally.

---

## 11. Accessibility and Quality Checklist

Before considering the interface complete, verify:

- [ ] All inputs have visible labels.
- [ ] All buttons have meaningful accessible names.
- [ ] Keyboard navigation works.
- [ ] Focus indicators are visible.
- [ ] Text contrast is sufficient.
- [ ] Accuracy labels include text.
- [ ] Map information has an accessible alternative.
- [ ] Mobile controls are touch-friendly.
- [ ] Panels do not obscure essential controls.
- [ ] Reduced-motion preferences are respected.
- [ ] Validation messages are understandable.
- [ ] Error states are visually distinguishable.

---

## 12. Design Constraints

1. The map must remain the primary workspace.
2. The interface must use shared design tokens.
3. The design must support desktop, tablet, and mobile.
4. Essential functionality must not depend on hover.
5. Map markers must remain distinguishable.
6. Approximate and regional data must be visually identified.
7. The placeholder map must not imply actual map calibration.
8. Custom markers must be visually distinguishable from official game records.

---

**Document Status:** Initial Design Guidelines
**Project:** Deep Dive
