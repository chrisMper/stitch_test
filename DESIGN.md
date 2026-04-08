# Design System Document: The Spice & Stone Editorial

## 1. Overview & Creative North Star: "The Sensory Archive"

This design system is not merely a digital interface; it is a "Sensory Archive." Our Creative North Star moves away from the generic, grid-locked layouts of typical food apps toward a high-end editorial experience. We treat the UI as a curated gallery where Sri Lankan heritage meets modern minimalism.

To break the "template" look, we employ **Intentional Asymmetry**. Large-scale typography (Display-LG) should often be offset from the main content column, and imagery should bleed off the edges of the viewport or overlap container boundaries. By utilizing high-contrast typography scales and breathing room (whitespace), we evoke the feeling of a premium physical menu found in a Michelin-starred Colombo establishment.

---

### 2. Colors: Spices, Earth, and Atmosphere

Our palette is a sophisticated translation of Sri Lankan raw materials. The deep reds of dried chilies (`primary`), the vibrant ochre of turmeric, and the deep oceanic blues (`secondary`) are grounded by stone-like neutrals.

#### The "No-Line" Rule
To maintain a premium, seamless feel, **1px solid borders are strictly prohibited for sectioning.** Boundaries must be defined solely through background color shifts. For example, a section using `surface-container-low` should sit directly against a `surface` background. The transition of tone is the divider.

#### Surface Hierarchy & Nesting
Treat the interface as a physical stack of fine paper. 
- **Base:** `surface` (#fbf9f8)
- **Secondary Sections:** `surface-container-low` (#f6f3f2)
- **Interactive Layers/Cards:** `surface-container-lowest` (#ffffff) for a "lifted" feel.
Use these tiers to create depth without relying on outlines.

#### The "Glass & Gradient" Rule
To add "visual soul," use subtle gradients on primary actions (e.g., transitioning from `primary` #870500 to `primary-container` #b20f03). For floating navigation or overlays, apply **Glassmorphism**: use semi-transparent surface colors with a `backdrop-blur` of 12px–20px. This allows the vibrant colors of food photography to bleed through the UI, softening the experience.

---

### 3. Typography: The Editorial Voice

We pair the timeless, grounded weight of **Noto Serif** with the precision of **Plus Jakarta Sans**.

*   **Display & Headlines (Noto Serif):** These are our "Artistic" layer. Use `display-lg` (3.5rem) for hero titles. The serif evokes tradition, history, and the handwritten recipes of heritage.
*   **Body & Titles (Plus Jakarta Sans):** These are our "Functional" layer. This modern sans-serif provides the "Modern" counter-balance. Use `body-lg` (1rem) for descriptions to ensure high legibility against the organic background tones.
*   **Labels (Plus Jakarta Sans):** Used for metadata (e.g., spice levels, prep time). Small, all-caps, and tracked out (letter-spacing) to feel like a premium architectural drawing.

---

### 4. Elevation & Depth: Tonal Layering

We reject the heavy drop shadows of the early 2000s. Depth is a whisper, not a shout.

*   **The Layering Principle:** Place a `surface-container-lowest` card on a `surface-container-low` section. This creates a natural "pop" based on light physics, not artificial lines.
*   **Ambient Shadows:** If a floating element (like a "Book a Table" FAB) requires a shadow, it must use a blur of `24px` or higher at `6%` opacity. The shadow color should be a tinted version of `on-surface` (#1b1c1c), never pure black.
*   **The "Ghost Border" Fallback:** In rare accessibility cases where a container needs a edge, use a "Ghost Border": the `outline-variant` token at **15% opacity**.
*   **Glassmorphism:** Use semi-transparent `surface-container` tiers with backdrop filters to make the layout feel integrated into the environment.

---

### 5. Components: The Primitive Set

#### Buttons
*   **Primary:** Solid `primary` background with `on-primary` text. High-end buttons use the `lg` (0.5rem) roundedness scale—avoid full pills to keep it feeling architectural.
*   **Secondary:** `surface-container-high` background. No border.
*   **Tertiary:** Text-only in `primary` with an icon.

#### Cards & Lists
*   **Strict Rule:** **Forbid the use of divider lines.**
*   Separate menu items using vertical whitespace from our scale (e.g., `8` - 2.75rem).
*   Use a `surface-container-low` background for the entire list, and `surface-container-lowest` for the featured "Chef’s Specials" cards to create a natural hierarchy.

#### Input Fields
*   **Style:** Minimalist underline style or a very soft `surface-container-highest` background fill. 
*   **Focus State:** Transition the underline/fill to `secondary` (#375ca8). Avoid thick glowing outlines.

#### Custom Component: The "Ingredients Chip"
*   Use `surface-variant` backgrounds with `on-surface-variant` text. These should be tiny (`label-sm`) and used to denote ingredients like "Cardamom" or "Ceylon Cinnamon," styled with a `md` (0.375rem) corner radius.

---

### 6. Do’s and Don’ts

#### Do
*   **Do** use extreme whitespace (`20` or `24` spacing tokens) between major sections to let the design breathe.
*   **Do** use asymmetrical image placements—let a photo of a cinnamon stick overlap a text container.
*   **Do** use `notoSerif` for numerical values in prices to make them feel "valuable."

#### Don’t
*   **Don’t** use pure black (#000000). Use `on-surface` (#1b1c1c) for text to maintain a natural, stone-like softness.
*   **Don’t** use 1px dividers to separate food items; use the `spacing` scale to create distinction through distance.
*   **Don’t** use "Standard" icons. Choose thin-stroke (1pt or 1.5pt) icons that match the elegance of `plusJakartaSans`.

#### Accessibility Note
Ensure that when using `primary` (#870500) text on `surface`, you check contrast ratios. If the red is too vibrant for small body text, default to `on-surface` for readability and use `primary` for accent titles only.