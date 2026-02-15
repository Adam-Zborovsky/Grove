# Grove — Your Living Wellness Garden

> Your life is a garden. Every small act of care makes something grow.

---

## 1. Project Overview

**Grove** is a Flutter mobile app that transforms personal wellness into a living, breathing garden. Each dimension of your life — fitness, mental health, learning, relationships, creativity, rest — is represented as a plant that grows, blooms, wilts, or flourishes based on your real daily actions.

Instead of streak counters that breed anxiety or gamified points that feel hollow, Grove uses the most natural form of intrinsic motivation: **the desire to care for something alive and beautiful.** You don't "complete 7/7 habits." You water your garden, and it grows.

**The name:** A grove is a small, intimate group of trees growing together. It represents the multiple areas of your life thriving side by side — not in isolation, but as an interconnected ecosystem where each part strengthens the others.

**Elevator Pitch:** "Grove is the wellness app that replaces your 6 siloed health apps with one living garden. Your fitness is a tree. Your calm is a flower. Your curiosity is a vine. Do something good for yourself, and watch your garden come alive."

---

## 2. Problem Statement

### The Research

| Stat | Source |
|------|--------|
| Only **4% of users** continue using a mental health app after 15 days | The Decision Lab, 2025 |
| Users are **"tired of app fragmentation"** across wellness categories | Daily Iowan / Wellness App Report, 2025 |
| Fitness apps are linked to **disordered eating and compulsive exercise** | British Journal of Health Psychology, 2025 |
| Wellness apps **overwhelm users with metrics** rather than building intrinsic motivation | Harvard Health / CNN, 2025-2026 |
| The integrated wellness app market is projected to hit **$17B+ by 2030** | Mental Health Platform Market Analysis |
| **77% of app users** leave within 3 days of download | Industry benchmark |

### Why Current Apps Fail

**Finch (Self-Care Pet)**
- 12-hour forced waits between bird interactions
- Limited exploration areas (only forest)
- Childlike aesthetic limits adult appeal
- Single pet, single dimension
- Premium is $80/year for minor extras

**Fabulous (Routine Planner)**
- UX is "a mess with so many menus, choices, letters, and buttons"
- Can only set daily habits (no 3x/week, no flexible scheduling)
- Linear journey stalls after Morning Routine graduation
- Subscription confusion and unexpected charges
- 58-year-old users give up within 2 days from navigation frustration

**Habitica (RPG Habits)**
- Retro pixel art alienates non-gamers
- Complex RPG mechanics distract from actual wellness
- Intimidating for beginners
- No integration with health data
- No guided routines or reflections

**Forest (Focus Timer)**
- Single dimension — focus time only
- No wellness, no fitness, no mental health
- Static tree mechanic gets repetitive
- No insights or pattern analysis

**Headspace / Calm**
- Meditation silos — no fitness, nutrition, or habit integration
- Expensive ($70-100/year)
- Passive consumption, not active life management
- No goal tracking or progress across life dimensions

### The Gap Grove Fills

No app unifies fitness, mental health, habits, journaling, sleep, and personal growth into a single experience that:
1. Feels **alive and organic** rather than clinical or gamified
2. Uses **intrinsic motivation** (caring for a garden) rather than guilt/streaks
3. Adapts to **your natural rhythm** instead of imposing rigid daily checklists
4. Provides **meaningful insights** across life dimensions
5. Is **beautiful enough** that you want to open it, not because you have to

---

## 3. Target Users

### Persona 1: "Tired of Ten Apps" — Mia, 27, Marketing Coordinator

- Has Headspace, MyFitnessPal, Streaks, Sleep Cycle, and Daylio installed
- Opens each for 2 days then forgets
- Wants ONE place that captures her daily wellness without juggling apps
- Aesthetics matter to her — she abandoned Habitica after 10 minutes because it looked like a 2005 Flash game
- Needs: Unified tracking, beautiful design, gentle reminders, no guilt

### Persona 2: "Fresh Start" — David, 34, Software Engineer

- Burned out, therapist recommended building daily routines
- Tried Fabulous but got lost in the menus and gave up
- Wants something simple to start: morning routine, short meditation, daily walk
- Likes data and insights but doesn't want to be overwhelmed upfront
- Needs: Guided onboarding, progressive complexity, clear progress visualization

### Persona 3: "Quiet Achiever" — Aisha, 22, Graduate Student

- Deeply intrinsically motivated but struggles with consistency
- Loves the idea of growing something through daily care
- Journals sporadically in Apple Notes, wants a better home for reflections
- Limited budget — won't pay $80/year for an app
- Needs: Beautiful journaling, free core experience, gentle accountability

### Persona 4: "Life in Balance" — Raj, 41, Father of Two

- Feels like career dominates everything, wants to invest in health and family time
- Tried fitness apps but they made him feel worse about missing days
- Wants to see a holistic view: "Am I spending enough time on what matters?"
- Opens phone mostly on commute and before bed
- Needs: Quick check-ins, life balance visualization, no judgment for off days

---

## 4. Stitch Design DNA

> This section defines the complete visual language of Grove. Use this as the **design context** for all Stitch `generate_screen_from_text` prompts. Feed this section into `extract_design_context` or prepend it to every screen generation prompt.

### 4.1 Brand Personality

Grove feels like walking through a calm botanical garden at golden hour. It is **warm, alive, unhurried, and gently encouraging.** The UI balances organic illustrated elements with clean modern typography and spacious layout. It never feels clinical (like a health dashboard) or childish (like a virtual pet game). It feels like a beautiful tool made by someone who cares about your wellbeing.

### 4.2 Color Palette

```
CORE PALETTE
────────────────────────────────────────────
Grove Green (Primary)     #059669  rgb(5, 150, 105)
Leaf Light                #34D399  rgb(52, 211, 153)
Canopy Dark               #064E3B  rgb(6, 78, 59)

Sunbeam Gold (Accent)     #F59E0B  rgb(245, 158, 11)
Warm Amber                #D97706  rgb(217, 119, 6)
Honey Glow                #FCD34D  rgb(252, 211, 77)

Earth Brown               #78350F  rgb(120, 53, 15)
Bark                      #92400E  rgb(146, 64, 14)
Soil                      #451A03  rgb(69, 26, 3)

Petal Rose                #FB7185  rgb(251, 113, 133)
Bloom Pink                #FDA4AF  rgb(253, 164, 175)

Sky Blue                  #0EA5E9  rgb(14, 165, 233)
Rain Light                #7DD3FC  rgb(125, 211, 252)

Lavender Dusk             #8B5CF6  rgb(139, 92, 246)
Twilight                  #A78BFA  rgb(167, 139, 250)

LIGHT THEME SURFACES
────────────────────────────────────────────
Background                #FEFDF8  (warm off-white, slight cream)
Surface                   #F5F0E8  (parchment)
Surface Elevated          #FFFFFF
Card Background           #FFFFFF  with 0.6 opacity over garden bg
Text Primary              #1C1917  (stone-900)
Text Secondary            #57534E  (stone-600)
Text Tertiary             #A8A29E  (stone-400)
Border                    #E7E5E4  (stone-200)

DARK THEME SURFACES (Forest Night)
────────────────────────────────────────────
Background                #0C1A0F  (deep forest black-green)
Surface                   #162419  (dark moss)
Surface Elevated          #1E3224  (midnight canopy)
Card Background           #1E3224  with 0.7 opacity, glass blur
Text Primary              #F5F0E8  (warm parchment)
Text Secondary            #A8A29E  (stone-400)
Text Tertiary             #78716C  (stone-500)
Border                    #2D4A35  (dark emerald border)

SEMANTIC COLORS
────────────────────────────────────────────
Success / Growth          #059669  (Grove Green)
Warning / Needs Water     #F59E0B  (Sunbeam Gold)
Danger / Wilting          #EF4444  (Red-500)
Info / Rain               #0EA5E9  (Sky Blue)
Rest / Sleep              #8B5CF6  (Lavender Dusk)
```

### 4.3 Typography

```
FONT FAMILIES
────────────────────────────────────────────
Primary Headings:     "DM Serif Display" (elegant, organic serif)
Secondary Headings:   "Plus Jakarta Sans" (clean geometric sans, 600-700 weight)
Body Text:            "Plus Jakarta Sans" (400-500 weight)
Accent / Labels:      "Plus Jakarta Sans" (500 weight, letter-spacing +0.5px)
Monospace / Data:     "JetBrains Mono" (for streaks, stats, timers)

TYPE SCALE (Mobile)
────────────────────────────────────────────
Display Large:   DM Serif Display    32px / 40px line   weight 400
Display Medium:  DM Serif Display    28px / 36px line   weight 400
Heading 1:       Plus Jakarta Sans   24px / 32px line   weight 700
Heading 2:       Plus Jakarta Sans   20px / 28px line   weight 600
Heading 3:       Plus Jakarta Sans   17px / 24px line   weight 600
Body Large:      Plus Jakarta Sans   16px / 24px line   weight 400
Body:            Plus Jakarta Sans   14px / 20px line   weight 400
Body Small:      Plus Jakarta Sans   12px / 16px line   weight 400
Caption:         Plus Jakarta Sans   11px / 14px line   weight 500
Label:           Plus Jakarta Sans   12px / 16px line   weight 600, +0.5px spacing
Mono Data:       JetBrains Mono      14px / 20px line   weight 500
```

### 4.4 Spacing & Grid

```
BASE UNIT: 8px
────────────────────────────────────────────
xs:    4px     (tight inner padding)
sm:    8px     (compact spacing)
md:    16px    (standard element gap)
lg:    24px    (section spacing)
xl:    32px    (major section breaks)
2xl:   48px    (page-level spacing)
3xl:   64px    (hero areas)

SCREEN PADDING:   20px horizontal
CARD PADDING:     16px (compact) / 20px (standard) / 24px (spacious)
CARD GAP:         12px between cards in a list
SECTION GAP:      32px between major sections
```

### 4.5 Shape & Elevation

```
BORDER RADIUS
────────────────────────────────────────────
Small (chips, badges):         8px
Medium (cards, inputs):        16px
Large (modals, sheets):        24px
Full (avatars, FABs):          9999px

ELEVATION (Light Mode)
────────────────────────────────────────────
Level 0 (flat):       none
Level 1 (cards):      0 1px 3px rgba(28,25,23,0.06), 0 1px 2px rgba(28,25,23,0.04)
Level 2 (dropdowns):  0 4px 12px rgba(28,25,23,0.08), 0 2px 4px rgba(28,25,23,0.04)
Level 3 (modals):     0 12px 32px rgba(28,25,23,0.12), 0 4px 8px rgba(28,25,23,0.06)

ELEVATION (Dark Mode) — use subtle glow instead of shadow
────────────────────────────────────────────
Level 1 (cards):      0 0 0 1px rgba(52,211,153,0.06)
Level 2 (dropdowns):  0 0 0 1px rgba(52,211,153,0.08), 0 4px 16px rgba(0,0,0,0.3)
Level 3 (modals):     0 0 0 1px rgba(52,211,153,0.1), 0 8px 32px rgba(0,0,0,0.5)

GLASS MORPHISM (used for cards overlaying garden)
────────────────────────────────────────────
Background:   rgba(255,255,255,0.72)  (light) / rgba(30,50,36,0.65) (dark)
Blur:         20px backdrop-filter
Border:       1px solid rgba(255,255,255,0.3) (light) / rgba(52,211,153,0.1) (dark)
```

### 4.6 Component Tokens

```
BUTTONS
────────────────────────────────────────────
Primary:    bg #059669, text white, radius 9999px, h 48px, px 24px, font 15px/600
Secondary:  bg transparent, border 1.5px #059669, text #059669, radius 9999px, h 48px
Ghost:      bg transparent, text #059669, h 40px, px 16px
Danger:     bg #FEE2E2, text #DC2626, radius 9999px, h 48px

INPUTS
────────────────────────────────────────────
Height:     52px
Background: #F5F0E8 (light) / #1E3224 (dark)
Border:     1.5px solid #E7E5E4, focus: 2px solid #059669
Radius:     12px
Font:       15px Plus Jakarta Sans, weight 400
Label:      12px Plus Jakarta Sans, weight 600, text #57534E, above input with 6px gap

CARDS
────────────────────────────────────────────
Background:   white (light) / #1E3224 (dark)
Border:       1px solid #E7E5E4 (light) / 1px solid #2D4A35 (dark)
Radius:       16px
Padding:      20px
Shadow:       Level 1

CHIPS / TAGS
────────────────────────────────────────────
Height:     32px
Padding:    0 12px
Radius:     8px
Font:       12px/600 Plus Jakarta Sans
Colors:     Each wellness category gets its own bg tint + text color:
  - Body:         bg #D1FAE5  text #065F46
  - Mind:         bg #EDE9FE  text #5B21B6
  - Learn:        bg #DBEAFE  text #1E40AF
  - Connect:      bg #FFE4E6  text #9F1239
  - Create:       bg #FEF3C7  text #92400E
  - Rest:         bg #E0E7FF  text #3730A3

BOTTOM NAVIGATION
────────────────────────────────────────────
Height:     72px (plus safe area)
Background: white / #0C1A0F (dark) with subtle top border
Active:     #059669 icon + label
Inactive:   #A8A29E icon + label
Icon size:  24px
Label:      10px Plus Jakarta Sans, weight 600
Items:      Garden, Check-in, Routines, Insights, Profile
```

### 4.7 Iconography & Illustration Style

```
ICONS
────────────────────────────────────────────
Style:        Outlined, 1.5px stroke, rounded caps and joins
Size:         24px standard, 20px compact, 32px feature
Source:       Phosphor Icons (rounded variant) — or Lucide as fallback
Color:        Inherits text color or semantic color

ILLUSTRATIONS
────────────────────────────────────────────
Style:        Semi-flat organic illustration with subtle grain texture
Plants:       Stylized but recognizable — not photorealistic, not cartoon
              Soft gradients within leaf/petal shapes
              Subtle shadow at base for grounding
              Gentle sway animation on interaction
Colors:       Pull from the core palette with 60% saturation
Backgrounds:  Soft gradient skies that shift with time-of-day
              Light: cream → pale blue → warm gold (morning/day/evening)
              Dark: deep blue-green → indigo → midnight
Empty States: Illustrated seed packet / bare soil with hopeful message
```

---

## 5. Screen-by-Screen Specifications (Stitch-Ready Prompts)

> Each screen below is written as a **complete prompt** you can feed directly into Stitch's `generate_screen_from_text` tool. Prepend the Design DNA section (Section 4) as the design context for visual consistency across all screens.

---

### Screen 01: Splash / Launch Screen

**Stitch Prompt:**

```
Design a mobile app splash screen for "Grove", a wellness garden app.

Centered layout on a warm off-white background (#FEFDF8). In the center, a minimal
illustrated logo: a small cluster of three stylized trees in varying heights using
Grove Green (#059669), Leaf Light (#34D399), and Canopy Dark (#064E3B). Below the trees,
the word "Grove" in DM Serif Display font at 36px, color #1C1917. Beneath that, the
tagline "your living wellness garden" in Plus Jakarta Sans 14px weight 400, color #57534E,
letter-spacing +1px, all lowercase.

A subtle radial gradient emanates from behind the trees — a very faint golden glow
(#FCD34D at 5% opacity) suggesting sunlight. The overall feeling is calm, natural,
and inviting. No other UI elements. No buttons. Just the logo, wordmark, and tagline
floating in warm white space.

Dimensions: 390x844 (iPhone 15 proportions). Mobile app screen.
```

---

### Screen 02: Onboarding — Welcome

**Stitch Prompt:**

```
Design the first onboarding screen for "Grove", a wellness garden mobile app.
Light theme, background #FEFDF8.

TOP 60% of screen: A beautiful illustration of a person kneeling in a small garden,
planting a seedling. The garden is simple — just bare soil with one small green sprout.
The illustration style is semi-flat with soft gradients and a subtle grain texture.
Colors use Grove Green (#059669), Earth Brown (#78350F), Sunbeam Gold (#F59E0B) for
sunlight rays, and Sky Blue (#0EA5E9) for the sky area. The person is drawn simply,
no detailed face — just warm skin tones and comfortable clothes.

BOTTOM 40%: White area with content centered.
- Heading: "Every garden starts with a single seed" in DM Serif Display, 28px, color
  #1C1917, center-aligned, max 280px width.
- Body text below (12px gap): "Grove helps you grow every part of your life — your body,
  your mind, your creativity, your connections — one small daily act at a time." in
  Plus Jakarta Sans 15px weight 400, color #57534E, center-aligned, max 300px width,
  line-height 22px.
- 32px below the text: A full-width primary button, height 52px, background #059669,
  text "Plant Your First Seed" in white 16px weight 600, border-radius 9999px,
  20px horizontal margin.
- 12px below: Ghost button text "I already have an account" in #059669, 14px weight 500.
- Page indicator dots at very bottom: 4 dots, first filled (#059669), rest outlined
  (#E7E5E4), 8px diameter, 8px gap.

Overall feeling: hopeful, inviting, like the beginning of something good.
Dimensions: 390x844 mobile.
```

---

### Screen 03: Onboarding — Choose Your Seeds

**Stitch Prompt:**

```
Design the second onboarding screen for "Grove", a wellness garden mobile app.
Light theme, background #FEFDF8.

TOP: 48px from top safe area. Heading "What do you want to grow?" in DM Serif Display,
28px, #1C1917, center-aligned. Below (8px gap): "Choose the areas of life you want to
nurture. You can always add more later." in Plus Jakarta Sans 14px, #57534E, center-aligned.

MAIN CONTENT (24px below subtitle): A 2-column grid of selectable cards with 12px gap.
Each card is 170px wide, auto height, border-radius 16px, padding 16px. Unselected:
white background, 1px border #E7E5E4. Selected: tinted background matching the category
color at 10% opacity, 2px border matching category color, subtle checkmark in top-right.

The 6 seed category cards:

1. BODY — Illustrated tiny oak tree icon (green). Label "Body" in 15px/600 Plus Jakarta
   Sans. Subtitle "Fitness, movement, nutrition" in 12px/400, #57534E.
   Category color: #059669. Selected bg: #D1FAE5.

2. MIND — Illustrated lavender flower icon (purple). Label "Mind". Subtitle "Calm,
   meditation, breathing". Color: #8B5CF6. Selected bg: #EDE9FE.

3. LEARN — Illustrated climbing vine icon (blue). Label "Learn". Subtitle "Reading,
   skills, curiosity". Color: #0EA5E9. Selected bg: #DBEAFE.

4. CONNECT — Illustrated rose bush icon (pink). Label "Connect". Subtitle "Relationships,
   family, community". Color: #F43F5E. Selected bg: #FFE4E6.

5. CREATE — Illustrated sunflower icon (amber). Label "Create". Subtitle "Art, writing,
   music, building". Color: #D97706. Selected bg: #FEF3C7.

6. REST — Illustrated moonflower icon (indigo). Label "Rest". Subtitle "Sleep, recovery,
   downtime". Color: #6366F1. Selected bg: #E0E7FF.

Show 3 cards selected (Body, Mind, Rest) as default state.

BOTTOM: Fixed bottom area with primary button "Continue" (#059669, full-width pill, 52px
height, 20px margin). Page dots: second dot filled.

Dimensions: 390x844 mobile.
```

---

### Screen 04: Onboarding — Set Your Rhythm

**Stitch Prompt:**

```
Design the third onboarding screen for "Grove", a wellness garden mobile app.
Light theme, background #FEFDF8.

TOP: Heading "When does your day bloom?" in DM Serif Display, 28px, #1C1917, centered.
Subtitle: "We'll tailor your routines and reminders to match your natural rhythm."
14px Plus Jakarta Sans, #57534E, centered.

MAIN CONTENT: Three large selectable cards stacked vertically with 12px gap, 20px
horizontal margin. Each card: white background, 16px radius, 20px padding, 1px border
#E7E5E4. When selected: border 2px #059669, faint green tint background.

Card 1 — EARLY BIRD
  Left side: Small sunrise illustration (warm gold #F59E0B gradient sky).
  Right content: "Early Bird" in 17px/600 Plus Jakarta Sans, #1C1917. Below: "I'm up
  before 7am and at my best in the morning" in 13px/400, #57534E.
  Time range badge: "5:00 – 6:30 AM" in 11px JetBrains Mono, chip style.

Card 2 — STEADY RISER (shown selected)
  Left side: Mid-morning sun illustration (bright gold with blue sky).
  "Steady Riser" heading. "I wake between 7-9am and hit my stride mid-morning".
  Time range: "7:00 – 9:00 AM".

Card 3 — NIGHT OWL
  Left side: Moon and stars illustration (Lavender Dusk #8B5CF6 night sky).
  "Night Owl" heading. "Mornings are rough. I come alive in the afternoon and evening."
  Time range: "9:00 – 11:00 AM".

BOTTOM: Primary button "Continue" + page dots (third filled).
Dimensions: 390x844 mobile.
```

---

### Screen 05: Garden Dashboard (Main Home Screen)

**Stitch Prompt:**

```
Design the main dashboard screen for "Grove", a wellness garden mobile app. This is
the most important screen — the emotional heart of the app. Light theme.

BACKGROUND: A soft gradient sky filling the top 65% of the screen. Gentle gradient from
pale warm blue (#E0F2FE) at top to cream (#FEFDF8) at bottom, suggesting a calm daytime
sky. Very subtle, illustrated wispy clouds at 10% opacity.

GARDEN AREA (top 60%): An illustrated garden scene occupying the upper portion. Five
stylized plants growing from a gentle earth-toned ground strip (#D4C4A8 to #78350F
gradient) at the midpoint of the screen. The plants correspond to the user's chosen
wellness areas:

  - A medium oak tree (BODY, green #059669) — healthy, full leaves
  - A lavender cluster (MIND, purple #8B5CF6) — in bloom, 3 stems
  - A climbing vine on a small trellis (LEARN, blue #0EA5E9) — growing upward
  - A rose bush (CONNECT, pink #F43F5E) — one open bloom, buds forming
  - A moonflower (REST, indigo #6366F1) — slightly droopy, needs attention

Each plant has a subtle circular "needs water" indicator if attention is needed — a
small animated water drop icon near the droopy moonflower.

FLOATING HEADER: Over the garden, top-left "Good morning, Mia" in Plus Jakarta Sans
17px/600 #1C1917. Below that: "Your garden is thriving" in 13px/400 #57534E. Top-right:
circular avatar placeholder (40px, border-radius 9999px) and a notification bell icon
(24px, #57534E).

SCROLLABLE PANEL (bottom 45%): A white rounded panel that rises from the bottom with
border-radius 24px at top corners, overlapping the garden by about 5%. White background,
Level 2 shadow. Contains:

  - A small drag handle (40px wide, 4px tall, #E7E5E4, centered, radius 9999px) at top.
  - "Today's Care" section heading in Plus Jakarta Sans 17px/600, with "See all" link
    in #059669 14px/500 right-aligned.
  - A horizontal scrolling row of "care cards" — small cards (140px wide, 160px tall,
    16px radius, category-colored top border 3px) showing:
      * Icon of the activity (24px, category color)
      * Activity name: "Morning Walk" / "5-min Breathe" / "Read 10 pages" / "Call Mom"
        in 13px/600 #1C1917
      * Duration: "20 min" in 11px JetBrains Mono, #A8A29E
      * Category chip at bottom: "Body" / "Mind" / "Learn" / "Connect" in appropriate
        category color, 10px font, pill shape
      * Checkbox circle (20px) top-right — unchecked (#E7E5E4 border) or checked
        (filled category color with white checkmark)
    Show 3.5 cards visible (last one cut off to imply scroll).

  - 24px gap, then "Garden Health" section. A row of 5 small circular plant status
    indicators (40px each, 8px gap) showing each plant as a tiny icon with a colored
    ring indicating health: green ring = thriving, amber ring = needs care, red ring =
    wilting. Labels beneath each: "Body" "Mind" "Learn" "Connect" "Rest" in 10px.

BOTTOM NAVIGATION BAR: 72px height, white background, subtle top border #E7E5E4.
5 items centered:
  - Garden (tree icon, active — #059669 icon + label)
  - Check-in (clipboard-check icon, inactive — #A8A29E)
  - Routines (play-circle icon, inactive)
  - Insights (bar-chart-2 icon, inactive)
  - Profile (user icon, inactive)
Labels in 10px/600 Plus Jakarta Sans. Active has small 4px dot above the icon in #059669.

Dimensions: 390x844 mobile.
```

---

### Screen 06: Plant Detail View

**Stitch Prompt:**

```
Design a plant detail screen for the "Body" wellness area in Grove, a wellness garden
app. Light theme, background #FEFDF8.

HEADER: Custom back arrow (left, 24px, #1C1917) and "Body" title centered in Plus
Jakarta Sans 17px/600. Right side: three-dot menu icon.

HERO SECTION (top 40%): Large illustrated oak tree centered on screen, approximately
200px tall. The tree is lush and full with varying shades of green (#059669, #34D399,
#064E3B). Subtle golden sunbeam rays behind it. Below the tree on a soil ground strip.

A "health ring" circles the base of the tree — a circular progress indicator (200px
diameter, 4px stroke) in Grove Green showing 78% filled. Inside the ring area, below
the tree: "Thriving" in 14px/600 #059669, and "Level 12 Oak" in 12px/400 #57534E.

GROWTH TIMELINE (below hero): A horizontal timeline strip showing the last 7 days as
small tree silhouettes that grow progressively taller from left to right (showing growth
over the week). Each day labeled Mon-Sun in 10px. Today highlighted with a circle.

SCROLLABLE CONTENT below, white background:

SECTION: "This Week's Growth" — heading 15px/600. A mini area chart (140px tall, full
width minus margins) showing growth score over 7 days. Line color #059669 with gradient
fill #059669→transparent. Y axis hidden, X axis shows day abbreviations.

SECTION: "Activities" — heading 15px/600. List of recent activities as rows:
  - Each row: left icon (category colored circle 36px with white icon), middle text
    (activity name 14px/500, timestamp "Today, 7:30 AM" in 12px/400 #A8A29E), right
    "+12 growth" badge in green chip.
  - Items: "Morning Run — 3.2 miles", "Healthy Lunch Logged", "Evening Stretch"

SECTION: "Milestones" — heading 15px/600. Horizontal scroll of milestone badges:
  circular achievement icons (56px) with labels. "7-Day Streak", "First 5K",
  "100 Activities". Earned ones are full color, unearned are #E7E5E4 silhouettes.

Dimensions: 390x844 mobile.
```

---

### Screen 07: Daily Check-In

**Stitch Prompt:**

```
Design a daily check-in screen for Grove, a wellness garden mobile app. This screen
appears when the user taps "Check-in" in the bottom nav. Light theme, background #FEFDF8.

HEADER: "Daily Check-In" centered in Plus Jakarta Sans 17px/600. Small "Skip" text
button right side, #A8A29E 14px.

TOP AREA: An illustrated watering can pouring water onto a small seedling. Soft,
calming illustration with greens and blues. Takes about 20% of screen height.

MAIN CONTENT — a vertically scrollable series of check-in cards:

CARD 1 — MOOD (most prominent, at top)
  White card, 16px radius, 20px padding, full width minus 20px margins.
  Label: "How are you feeling?" in DM Serif Display 20px, #1C1917.
  Below: A row of 5 mood icons (40px each, 12px gap, centered):
    - Radiant (beaming sun) → #059669
    - Good (slight smile) → #34D399
    - Okay (neutral) → #F59E0B
    - Low (slight frown) → #D97706
    - Struggling (rain cloud) → #8B5CF6
  Each is a circular button with soft background tint when selected and the icon/emoji
  centered. Labels below each: "Radiant" "Good" "Okay" "Low" "Struggling" in 10px.
  "Good" is shown selected with a 2px ring in its color.

CARD 2 — ENERGY
  "How's your energy?" in 17px/600 Plus Jakarta Sans.
  A custom slider from 1-10. Track is a gradient bar from Lavender Dusk (#8B5CF6, low)
  through Sunbeam Gold (#F59E0B, mid) to Grove Green (#059669, high). Thumb is a white
  circle (28px) with Level 2 shadow. Current value "7" shown above thumb in JetBrains
  Mono 14px/600. Labels: "Running on empty" left, "Fully charged" right in 11px #A8A29E.

CARD 3 — SLEEP
  "How did you sleep?" in 17px/600 Plus Jakarta Sans.
  Three selectable pill buttons in a row: "Poorly" "Okay" "Great" — each 100px wide,
  40px tall, radius 9999px, 12px gap. Unselected: #F5F0E8 bg, #57534E text. Selected:
  Lavender Dusk bg #8B5CF6, white text. "Okay" shown selected.
  Below: optional "Hours slept" input — a small stepper showing "7.5 hrs" in JetBrains
  Mono with minus/plus circular buttons on each side.

CARD 4 — QUICK NOTE (optional, collapsed by default)
  "Anything on your mind?" in 15px/500. A text area input, 3 lines tall, #F5F0E8
  background, 12px radius, placeholder text "Write a thought, a gratitude, anything..."
  in #A8A29E italic.

BOTTOM: Fixed bottom area with primary button "Water Your Garden" in pill shape, #059669
background, white text 16px/600, 52px tall, full width minus 40px. A small leaf icon
before the text. This button is the primary CTA.

Dimensions: 390x844 mobile.
```

---

### Screen 08: Routines Screen

**Stitch Prompt:**

```
Design the Routines screen for Grove, a wellness garden mobile app. Light theme,
background #FEFDF8.

HEADER: "Routines" in Plus Jakarta Sans 20px/700, left-aligned, 20px margin.
Right side: "+" icon button (40px circle, #F5F0E8 bg, #059669 icon) to create new routine.

SECTION: "Active Routines" — 15px/600 heading, 12px below header.

Three routine cards stacked vertically with 12px gap:

CARD 1 — "Morning Bloom" routine
  White card, 16px radius, 20px padding. Left: vertical accent bar (4px wide, full card
  height, radius 2px) in Sunbeam Gold #F59E0B.
  Content: "Morning Bloom" in 16px/600 #1C1917. Below: "6 steps · ~25 min" in 12px/400
  #A8A29E. Below that: a row of small step indicators — 6 tiny circles (8px) in a row.
  First 3 filled green (#059669 = completed today), 4th half-filled (in progress),
  last 2 empty (#E7E5E4). Far right: A play button circle (44px, #059669 bg, white
  triangle icon) to start the routine.
  Tags below: "Body" "Mind" chips in their category colors, pill shape, 10px text.

CARD 2 — "Focus Flow" routine
  Same card structure but with Sky Blue #0EA5E9 accent bar.
  "Focus Flow" title. "4 steps · ~45 min". Step indicators all empty (not started today).
  Tags: "Learn" "Create".

CARD 3 — "Evening Wind-Down" routine
  Lavender Dusk #8B5CF6 accent bar. "Evening Wind-Down" title.
  "5 steps · ~20 min". Tags: "Mind" "Rest". Dimmed slightly to indicate it's scheduled
  for later (8:30 PM shown in small text).

SECTION: "Suggested For You" — 15px/600 heading, 24px gap above.
A horizontal scroll of smaller suggestion cards (160px wide, 120px tall, 16px radius,
#F5F0E8 background):
  - "Deep Work Sprint" — Focus icon, "45 min", "Learn" chip
  - "Gratitude Walk" — Walking icon, "15 min", "Body" "Mind" chips
  - "Creative Hour" — Palette icon, "60 min", "Create" chip
Each has a "+" button at bottom-right corner to add.

BOTTOM NAV: Same as dashboard with "Routines" tab active (#059669).
Dimensions: 390x844 mobile.
```

---

### Screen 09: Active Routine Runner

**Stitch Prompt:**

```
Design the active routine runner screen for Grove. This is a fullscreen immersive view
when a user is actively doing a routine step. Light theme transitioning to a warm
gradient background.

BACKGROUND: Full-screen soft gradient — #FEFDF8 at top fading to a very light green
tint (#ECFDF5) at bottom, creating a warm greenhouse feeling.

TOP BAR (minimal): Left — "X" close button (24px, #57534E). Center — routine name
"Morning Bloom" in 14px/500 #57534E. Right — "3 of 6" step counter in 12px JetBrains
Mono, #A8A29E.

A horizontal progress bar below the top bar: thin (3px), full screen width. Background
#E7E5E4, filled portion #059669 showing 50% progress (step 3 of 6). Smooth rounded ends.

CENTER (main content, vertically centered):

The current step displayed prominently:
- A large circular icon area (120px diameter, #D1FAE5 background circle). Inside: an
  illustrated icon for the current activity — a person in meditation pose, simple line
  art in #059669.
- 24px below: "5-Minute Breathwork" in DM Serif Display 24px, #1C1917, centered.
- 8px below: "Breathe in for 4 counts, hold for 4, exhale for 4. Let your mind settle."
  in Plus Jakarta Sans 15px/400, #57534E, centered, max 280px width.

TIMER: 32px below the description, a large circular timer ring (160px diameter, 5px
stroke). Ring animates from #059669 to empty. Inside the ring: "3:42" in JetBrains Mono
28px/600, #1C1917. Below the ring: "remaining" in 11px #A8A29E.

CONTROLS: 32px below timer. Centered row of three circular buttons:
  - Previous step: 44px circle, #F5F0E8 bg, left-arrow icon #57534E
  - Pause/Play: 64px circle, #059669 bg, pause icon (two bars) in white
  - Skip step: 44px circle, #F5F0E8 bg, right-arrow icon #57534E

BOTTOM: "Complete Step" pill button, #059669, white text, 52px height, appears when
timer finishes (or as alternative to waiting).

Dimensions: 390x844 mobile.
```

---

### Screen 10: Insights & Analytics

**Stitch Prompt:**

```
Design the Insights screen for Grove, a wellness garden mobile app. Light theme,
background #FEFDF8.

HEADER: "Insights" in Plus Jakarta Sans 20px/700, left-aligned. Right side: a time
period selector pill — "This Week" with a small chevron-down, in 13px/500 #059669,
background #D1FAE5, radius 9999px, height 32px, padding 0 12px.

SECTION 1 — GARDEN HEALTH OVERVIEW
A wide card, white, 16px radius, 20px padding. Contains a radar/spider chart (200px
diameter, centered) with 5 axes labeled: Body, Mind, Learn, Connect, Rest. The filled
polygon uses a gradient from #059669 to #34D399 at 30% opacity, with dots at each
vertex in the respective category color. Values hover around 60-90% on each axis,
showing a balanced but imperfect garden. Clean axis lines in #E7E5E4.

Below the chart: "Overall Balance: 74%" in 14px/600 #1C1917, centered.
"Your garden is well-balanced this week. Rest could use more attention." in 12px/400
#57534E, centered.

SECTION 2 — WEEKLY ACTIVITY HEATMAP
Heading "Daily Activity" in 15px/600. A 7-column heatmap grid (Mon-Sun columns) with
rows for each wellness area. Each cell is a small rounded square (36px) colored by
intensity: lightest tint = no activity, medium = some, full category color = strong
activity that day. Creates a beautiful colored mosaic. Column labels: M T W T F S S
in 11px. Row labels: Body, Mind, Learn, Connect, Rest with their color dots.

SECTION 3 — STREAK GARDEN
Heading "Growth Streaks" in 15px/600.
Horizontal scroll of streak cards (120px wide, 80px tall, 12px radius):
  - Card shows: streak fire icon, "12 days" in JetBrains Mono 16px/600, "Body" label
    below in 10px category-colored chip.
  - Show 4 cards: Body (12 days, green), Mind (8 days, purple), Learn (5 days, blue),
    Rest (3 days, indigo). Last card cut off for scroll hint.

SECTION 4 — PATTERNS
Heading "Patterns Noticed" in 15px/600.
Two insight cards stacked:
  Card 1: Light green tint bg (#ECFDF5), 12px radius, 16px padding. Lightbulb icon
  (#059669). "You sleep 23% better on days you complete your Evening Wind-Down routine."
  in 13px/500 #1C1917.
  Card 2: Light purple tint bg (#EDE9FE). Brain icon (#8B5CF6). "Your focus peaks
  between 9-11 AM. Consider scheduling Learn activities then." in 13px/500.

BOTTOM NAV: Insights tab active.
Dimensions: 390x844 mobile.
```

---

### Screen 11: Journal Entry

**Stitch Prompt:**

```
Design a journal entry screen for Grove, a wellness garden mobile app. Light theme,
background #FEFDF8. This is where users write reflections.

HEADER: Left — back arrow. Center — date "February 15, 2026" in 14px/500 #57534E.
Right — "Save" text button in #059669 15px/600.

TOP MOOD STRIP: A slim horizontal bar showing today's check-in mood. Small sun icon +
"Good" text + "Energy: 7/10" in 12px/400 #57534E. Background #F5F0E8, 8px radius,
12px padding, full width minus 20px margins.

PROMPT CARD (optional — can be dismissed):
A card with light gold background (#FFFBEB), 12px radius, 16px padding. Small sparkle
icon in #D97706. Text: "What's one small thing that brought you joy today?" in
14px/500 italic #92400E. Dismiss "X" in top-right.

WRITING AREA: Large text input area taking the majority of screen space. No visible
border — just an open writing space. Placeholder text: "Start writing..." in 16px/400
#A8A29E italic. User text shown in 16px/400 Plus Jakarta Sans, #1C1917, line-height 28px
for comfortable reading.

The text area scrolls. Sample content shown: "Went for a walk this morning before the
rain. The air smelled like wet earth and it reminded me of hiking last summer with Jay.
Need to plan another trip. Felt genuinely grateful for the quiet moment."

TOOLBAR (floating at bottom of text area, above keyboard):
A slim horizontal toolbar, 48px height, #FFFFFF bg, top border #E7E5E4. Contains icon
buttons (24px, #57534E) in a row with 16px gap:
  - Bold (B), Italic (I), Photo (camera icon), Tag (adds category tag),
    Prompt (sparkle — get new writing prompt)

TAGS: Below the toolbar, a row of applied tags: "Mind" "Connect" as small chips in
their category colors.

Dimensions: 390x844 mobile.
```

---

### Screen 12: Profile & Settings

**Stitch Prompt:**

```
Design the Profile screen for Grove, a wellness garden mobile app. Light theme,
background #FEFDF8.

HEADER AREA: A soft green gradient banner (#ECFDF5 → #FEFDF8) in the top 15% of screen.

PROFILE CARD: Centered, overlapping the gradient. Circular avatar (80px, border-radius
9999px, 3px white border + Level 2 shadow). Below: "Mia Chen" in Plus Jakarta Sans
18px/700, #1C1917. Below: "Growing since March 2025" in 12px/400 #57534E. Below: "Level
14 Gardener" with a small leaf icon in #059669, 13px/500.

STATS ROW: 16px below profile, a row of 3 stat blocks evenly spaced:
  - "147" / "Days Active" (number in JetBrains Mono 20px/700 #1C1917, label 11px #A8A29E)
  - "12" / "Current Streak" (same style, with small flame icon)
  - "5" / "Plants" (same style, with small tree icon in #059669)
Dividers between: thin 1px #E7E5E4 vertical lines.

MENU SECTIONS: Below stats, standard settings list with section headings.

Section "My Garden" — 13px/600 #A8A29E, uppercase, letter-spacing +1px:
  - "Garden Preferences" (sliders icon, right chevron)
  - "Notification Schedule" (bell icon)
  - "Routines" (play-circle icon)
  - "Connected Apps" (link icon, badge "2" in green circle)

Section "Account":
  - "Edit Profile" (user icon)
  - "Subscription" (crown icon, "Free Plan" badge in #F59E0B chip)
  - "Data & Privacy" (shield icon)
  - "Export My Data" (download icon)

Section "Support":
  - "Help Center" (help-circle icon)
  - "Send Feedback" (message-square icon)
  - "Rate Grove" (heart icon, #FB7185)

Each menu item: 52px row height, 20px padding, left icon (24px, #57534E), label in
14px/400 #1C1917, right chevron or badge. Subtle divider between items.

BOTTOM: "Log Out" text button, center-aligned, #EF4444, 14px/500. 20px below last section.
Bottom nav: Profile tab active.

Dimensions: 390x844 mobile.
```

---

### Screen 13: Achievement Unlocked (Modal Overlay)

**Stitch Prompt:**

```
Design an achievement unlocked modal overlay for Grove, a wellness garden mobile app.
This appears as a celebratory popup when the user reaches a milestone.

OVERLAY: Full screen semi-transparent backdrop, rgba(28,25,23,0.5).

MODAL: Centered card, 320px wide, auto height, border-radius 24px, white background,
24px padding, Level 3 shadow. Centered content:

TOP: Subtle golden particle/sparkle effects around the top of the card (illustrated,
not animated — show as small star/diamond shapes in #FCD34D and #F59E0B at various
opacities scattered above the modal).

BADGE: A large circular achievement badge (100px diameter) centered at top of card.
Background gradient from #059669 to #34D399, with a white icon inside — a tree with
roots icon representing "Deep Roots" achievement. A subtle golden ring (2px, #FCD34D)
around the badge.

HEADING: "Achievement Unlocked!" in DM Serif Display 22px, #1C1917, center-aligned.
8px below: Achievement name "Deep Roots" in Plus Jakarta Sans 16px/600 #059669.
12px below: "You've completed 30 consecutive days of Body activities. Your oak tree
has never looked stronger." in 14px/400 #57534E, center-aligned, max 260px width.

REWARD: A small card-within-card, #F5F0E8 background, 12px radius, 12px padding,
full width. Shows: gift icon + "New garden decoration unlocked: Golden Watering Can"
in 13px/500 #1C1917.

BUTTONS: 20px below reward.
  Primary: "Celebrate!" pill button, #059669 bg, white text, 48px height, full width.
  8px below: "Share" ghost button with share icon, #059669 text, 14px/500.

Dimensions: 390x844 mobile (modal is centered within).
```

---

### Screen 14: Onboarding — Garden Preview (Final Onboarding Step)

**Stitch Prompt:**

```
Design the final onboarding screen for Grove showing the user their new garden for
the first time. Light theme.

FULL BACKGROUND: A beautiful illustrated garden scene filling the entire screen. Warm
golden-hour lighting. A gentle gradient sky from pale blue (#E0F2FE) at top through
soft peach (#FFF7ED) to warm cream at bottom.

The garden shows the user's chosen plants as SEEDLINGS — tiny, just-planted versions:
  - A tiny oak sapling with 3 leaves (Body, green)
  - A small lavender sprout (Mind, purple)
  - A baby moonflower bud (Rest, indigo)
All growing from freshly turned soil. A small watering can rests beside them.
The scene feels hopeful and new — everything is small but full of potential.

OVERLAY CONTENT (floating over the garden, bottom-aligned):

A glass-morphism card rising from the bottom — white at 80% opacity, 20px backdrop
blur, 24px top border-radius, 24px padding. No bottom radius (extends to screen edge).

Heading: "Your garden is planted" in DM Serif Display 24px, #1C1917.
Subtext: "These tiny seedlings will grow into something beautiful — one small act of
care at a time. Ready?" in 15px/400 #57534E, line-height 22px.

24px below: Primary button "Enter My Garden" — #059669 bg, white text "Enter My Garden"
with a small sparkle icon, 52px height, full width, pill shape.

12px below: "You can always change your seeds later" in 12px/400 #A8A29E, centered.

Page dots: fourth dot (final) filled.

Dimensions: 390x844 mobile.
```

---

### Screen 15: Dark Mode — Garden Dashboard (Night)

**Stitch Prompt:**

```
Design the Garden Dashboard in dark mode / night theme for Grove. Same layout as the
light mode dashboard (Screen 05) but with these changes:

BACKGROUND: Deep forest night sky gradient from #0C1A0F at bottom to dark blue-green
#0B1D1A at top. Subtle illustrated stars scattered in the upper sky (tiny white dots
at 40-60% opacity). A crescent moon illustration in the upper right corner, soft glow
in pale gold (#FCD34D at 15% opacity around it).

GARDEN AREA: Same 5 plants but rendered in moonlit colors — slightly darker, more
muted versions of their daytime colors. Subtle silver-blue highlights on leaves from
moonlight. The ground strip is darker (#3D2B1F). Fireflies: 3-4 tiny warm-gold dots
(#FCD34D) scattered among the plants at varying opacities, suggesting fireflies.

FLOATING HEADER: "Good evening, Mia" in 17px/600 #F5F0E8. "Time to wind down" in
13px/400 #A8A29E. Avatar and bell icon in #A8A29E.

SCROLLABLE PANEL: Dark surface #162419 background, radius 24px top corners. Border:
1px solid #2D4A35. Drag handle in #2D4A35.

"Tonight's Care" section — care cards with dark backgrounds (#1E3224), border 1px
#2D4A35. Text in #F5F0E8 (primary) and #A8A29E (secondary). Category-colored top
borders remain vibrant for contrast.

Care cards show evening activities: "Evening Journal" (Mind), "Chamomile Tea Ritual"
(Rest), "10-min Stretch" (Body).

Garden Health indicators: Same circular icons but with subtle glow effects instead of
solid fills. Ring colors remain vibrant against dark background.

BOTTOM NAV: #0C1A0F background, top border #2D4A35. Active tab #34D399 (Leaf Light
instead of Grove Green for better dark mode contrast). Inactive: #78716C.

Dimensions: 390x844 mobile.
```

---

## 6. Core Features — Detailed Specifications

### 6.1 The Living Garden

The centerpiece of Grove. A dynamic, illustrated garden that responds to your real activities.

**Plants & Growth System:**

| Wellness Area | Plant Type | Growth Stages | Color |
|---|---|---|---|
| Body | Oak Tree | Seed → Sprout → Sapling → Young Tree → Mature Oak → Ancient Oak | #059669 |
| Mind | Lavender | Seed → Sprout → Stem → Budding → Blooming → Full Garden | #8B5CF6 |
| Learn | Climbing Vine | Seed → Sprout → Tendril → Climbing → Canopy → Overgrown | #0EA5E9 |
| Connect | Rose Bush | Seed → Sprout → Leaves → Bud → Bloom → Rose Garden | #F43F5E |
| Create | Sunflower | Seed → Sprout → Stem → Budding → Bloom → Sunflower Field | #D97706 |
| Rest | Moonflower | Seed → Sprout → Vine → Budding → Night Bloom → Moon Garden | #6366F1 |

**Growth Mechanics:**
- Each plant has a **health score** (0-100)
- Activities add growth points (+5 to +20 depending on activity)
- Missing 2+ days causes gentle wilting (visual droop, desaturated color)
- Plants never die — they just need attention to recover
- Consecutive days of care trigger **bloom events** (special visual flourish)
- Plants interact: high Body + Mind = butterflies appear. High Rest = fireflies at night.

**Garden Decorations (Earned):**
- Golden Watering Can (30-day streak)
- Stone Path (complete all areas in one day, 7 times)
- Bird Bath (connect with 3 friends)
- Garden Bench (100 journal entries)
- Wind Chimes (50 routines completed)
- Fairy Lights (reach level 20 in any plant)

**Seasonal Themes:**
- Spring (Mar-May): Fresh greens, cherry blossom particles, rain showers
- Summer (Jun-Aug): Vibrant colors, butterflies, golden sunlight
- Autumn (Sep-Nov): Warm oranges/reds, falling leaves, amber light
- Winter (Dec-Feb): Soft whites, snow on branches, cozy warm glow from earth

### 6.2 Daily Check-In

A 60-second emotional check-in that waters your garden.

**Check-In Flow:**
1. Mood selection (5 levels with illustrated icons)
2. Energy slider (1-10 with color gradient)
3. Sleep quality (3 options + optional hours)
4. Quick note (optional text field with daily prompt)
5. "Water Your Garden" — submit action

**Post-Check-In:**
- Garden animates: rain falls briefly on plants
- Plants that needed attention perk up
- Growth points distributed based on mood/energy/sleep data
- Encouraging message appears: "Your lavender is looking happier today"

**Prompts (Rotating Daily):**
- "What's one small thing that brought you joy today?"
- "What are you grateful for this morning?"
- "If today had a color, what would it be and why?"
- "What would make today feel complete?"
- "Write one sentence to your future self"

### 6.3 Routines

Guided, timed sequences of activities that flow into each other.

**Routine Structure:**
- Name, description, estimated time
- Ordered list of steps (each with: name, description, duration, category)
- Schedule (daily, specific days, or on-demand)
- Time of day assignment (morning, afternoon, evening)

**Running a Routine:**
- Fullscreen immersive mode
- Step-by-step progression with timer
- Ambient background: subtle gradient that shifts with each step's category color
- Skip, pause, and replay controls
- Completion celebration with growth points

**Pre-Built Routine Templates:**
1. **Morning Bloom** (25 min): Hydrate → Stretch → Meditate → Journal → Set Intentions
2. **Focus Flow** (45 min): Clear desk → Breathwork → Deep work block → Short break
3. **Active Hour** (30 min): Warm-up → Exercise → Cool-down → Hydrate
4. **Creative Spark** (20 min): Freewrite → Sketch/Doodle → Reflect
5. **Evening Wind-Down** (20 min): Screen-off → Gentle stretch → Gratitude → Sleep prep
6. **Social Roots** (15 min): Reach out to someone → Quality conversation prompt → Reflect

**Custom Routine Builder:**
- Drag-and-drop step ordering
- Choose from activity library or create custom steps
- Set duration per step
- Assign categories
- Set schedule and reminders

### 6.4 Habit / Activity Tracking

Individual activities that feed plant growth outside of routines.

**Activity Types:**
- **Timed** (meditation, exercise, reading, creative time) — built-in timer
- **Counted** (glasses of water, pages read, miles walked) — increment counter
- **Boolean** (took vitamins, made bed, no screens after 9pm) — checkbox
- **Journaled** (gratitude entry, mood reflection) — text input

**Activity Library (Pre-Built):**

| Category | Activities |
|---|---|
| Body | Morning walk, Run, Yoga, Gym session, Stretching, Drink water, Healthy meal, Take vitamins |
| Mind | Meditate, Breathwork, Gratitude, CBT exercise, Therapy session, Digital detox, Mindful eating |
| Learn | Read, Online course, Practice skill, Listen to podcast, Watch documentary, Study session |
| Connect | Call family, Text a friend, Quality time, Help someone, Write a letter, Community event |
| Create | Write, Draw/Paint, Play music, Photography, Code a project, Cook something new, DIY craft |
| Rest | Nap, Early bedtime, Long bath, Nature walk, No-plan time, Gentle stretching, Tea ritual |

**Smart Scheduling:**
- Activities can be pinned to specific days
- "Anytime" activities appear in daily suggested queue
- Frequency goals: "Meditate 5x per week" (flexible, not rigid daily)
- Time-of-day suggestions based on user rhythm profile

### 6.5 Journal

Rich-text personal journaling integrated into the wellness ecosystem.

**Features:**
- Daily journal entries linked to check-in mood/energy
- Writing prompts (optional, rotating)
- Tag entries with wellness categories
- Add photos from camera or gallery
- Search across all entries
- Calendar view showing journal entries
- "On This Day" — reflections from the same date in previous months/years
- Export journal as PDF

### 6.6 Insights & Analytics

Pattern recognition and data visualization across all wellness dimensions.

**Dashboards:**
- **Balance Radar**: Spider/radar chart of all wellness areas (current week vs. previous)
- **Activity Heatmap**: 7-day × categories grid showing activity density by color intensity
- **Growth Timeline**: Area chart showing each plant's growth score over 30/90/365 days
- **Mood Trends**: Line chart of mood ratings over time, overlaid with activity correlations
- **Energy Patterns**: Heatmap of energy levels by day-of-week and time-of-day
- **Streak Dashboard**: All current streaks with historical best

**AI-Powered Patterns:**
- "You sleep 23% better on days you complete your Evening Wind-Down routine"
- "Your focus peaks between 9-11 AM — consider scheduling Learn activities then"
- "You tend to skip Body activities on Wednesdays. Want to adjust your schedule?"
- "Weeks where you journal 3+ times show 15% higher average mood scores"

### 6.7 Social Features

Lightweight social layer for accountability without social media noise.

**Features:**
- **Garden Visits**: Visit a friend's garden (read-only, see their plant health)
- **Encouragement**: Send "sunshine" (a golden light animation) to a friend's garden
- **Growth Circles**: Small groups (2-5 people) with shared weekly challenges
- **Shared Routines**: Send a routine template to a friend
- **Privacy First**: No public profiles, no feeds, no likes. Only mutual connections

### 6.8 Achievements & Progression

Earned rewards that unlock garden decorations and titles.

**Achievement Categories:**
- **Consistency**: Streak milestones (7, 14, 30, 60, 90, 180, 365 days)
- **Diversity**: "Renaissance Gardener" — activity in all 6 areas in one day
- **Depth**: Reach growth milestones in individual plants (Level 5, 10, 15, 20, 25)
- **Social**: Connect with friends, send encouragement, complete group challenges
- **Special**: Seasonal achievements, holiday events, hidden discoveries

**Progression System:**
- **Gardener Level** (1-50): Earned from total growth points across all plants
- **Titles**: "Seedling" → "Sprout Keeper" → "Garden Tender" → "Grove Master" → "Ancient Gardener"
- Each level unlocks: new garden decoration OR new routine template OR new plant variety

---

## 7. Flutter Tech Stack

### Core

| Package | Purpose |
|---------|---------|
| **flutter** 3.24+ | Framework |
| **dart** 3.5+ | Language |
| **flutter_riverpod** / **riverpod** | State management (clean, testable, scalable) |
| **go_router** | Declarative routing with deep links |
| **freezed** + **json_serializable** | Immutable data classes + JSON serialization |
| **dio** | HTTP client with interceptors |
| **hive_flutter** | Local key-value storage (lightweight, fast) |
| **drift** (formerly moor) | Local SQLite database for offline-first data |

### UI & Design

| Package | Purpose |
|---------|---------|
| **flutter_animate** | Declarative animation chains |
| **rive** or **lottie** | Complex plant growth animations |
| **fl_chart** | Beautiful charts (radar, line, bar, heatmap) |
| **flutter_svg** | SVG rendering for icons and illustrations |
| **cached_network_image** | Image caching |
| **shimmer** | Skeleton loading states |
| **google_fonts** | DM Serif Display + Plus Jakarta Sans + JetBrains Mono |
| **flex_color_scheme** | Comprehensive theming with light/dark mode |
| **flutter_staggered_grid_view** | Dynamic grid layouts |

### Backend & Services

| Package | Purpose |
|---------|---------|
| **supabase_flutter** | Backend-as-a-service (auth, database, storage, realtime) |
| **supabase** | Dart client for Supabase |
| **flutter_local_notifications** | Scheduled local notifications |
| **health** | Apple HealthKit / Google Fit integration |
| **geolocator** | Location for outdoor activity tracking |
| **image_picker** | Camera / gallery for journal photos |
| **share_plus** | Native sharing (achievements, garden screenshots) |
| **path_provider** | Local file paths |
| **flutter_secure_storage** | Encrypted credential storage |

### Dev & Testing

| Package | Purpose |
|---------|---------|
| **flutter_test** | Widget and unit testing |
| **integration_test** | E2E testing |
| **mocktail** | Mocking for tests |
| **very_good_analysis** | Lint rules (strict, clean) |
| **flutter_gen** | Asset code generation |
| **envied** | Environment variable management |

---

## 8. App Architecture

### Clean Architecture with Feature-First Structure

```
grove/
├── android/
├── ios/
├── assets/
│   ├── animations/              # Rive/Lottie plant animations
│   │   ├── oak_growth.riv
│   │   ├── lavender_bloom.riv
│   │   ├── vine_climb.riv
│   │   ├── rose_bloom.riv
│   │   ├── sunflower_grow.riv
│   │   ├── moonflower_night.riv
│   │   ├── rain_watering.riv
│   │   ├── fireflies.riv
│   │   └── celebration.riv
│   ├── illustrations/           # SVG illustrations
│   │   ├── onboarding/
│   │   ├── empty_states/
│   │   ├── achievements/
│   │   └── garden/
│   ├── icons/                   # Custom SVG icons
│   └── fonts/                   # Fallback fonts (if not using google_fonts)
├── lib/
│   ├── main.dart                # App entry point
│   ├── app.dart                 # MaterialApp setup, theme, router
│   │
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_theme.dart           # ThemeData for light & dark
│   │   │   ├── app_colors.dart          # Color palette constants
│   │   │   ├── app_typography.dart      # Text styles
│   │   │   ├── app_spacing.dart         # Spacing constants
│   │   │   └── app_shadows.dart         # Elevation & shadow tokens
│   │   ├── routing/
│   │   │   ├── app_router.dart          # GoRouter configuration
│   │   │   └── route_names.dart         # Named route constants
│   │   ├── constants/
│   │   │   ├── app_constants.dart       # App-wide constants
│   │   │   ├── wellness_categories.dart # Category definitions
│   │   │   └── growth_constants.dart    # Growth mechanics values
│   │   ├── utils/
│   │   │   ├── date_utils.dart
│   │   │   ├── string_utils.dart
│   │   │   └── number_utils.dart
│   │   ├── extensions/
│   │   │   ├── context_extensions.dart  # Theme, MediaQuery shortcuts
│   │   │   ├── date_extensions.dart
│   │   │   └── string_extensions.dart
│   │   ├── error/
│   │   │   ├── failures.dart            # Failure types
│   │   │   └── exceptions.dart          # Exception types
│   │   └── network/
│   │       ├── api_client.dart          # Dio setup with interceptors
│   │       └── network_info.dart        # Connectivity checking
│   │
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   │   ├── repositories/auth_repository_impl.dart
│   │   │   │   └── datasources/auth_remote_datasource.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/user.dart
│   │   │   │   ├── repositories/auth_repository.dart
│   │   │   │   └── usecases/sign_in.dart
│   │   │   └── presentation/
│   │   │       ├── providers/auth_provider.dart
│   │   │       ├── screens/login_screen.dart
│   │   │       ├── screens/register_screen.dart
│   │   │       └── widgets/auth_form.dart
│   │   │
│   │   ├── onboarding/
│   │   │   └── presentation/
│   │   │       ├── screens/welcome_screen.dart
│   │   │       ├── screens/seed_selection_screen.dart
│   │   │       ├── screens/rhythm_screen.dart
│   │   │       ├── screens/garden_preview_screen.dart
│   │   │       └── widgets/seed_card.dart
│   │   │
│   │   ├── garden/
│   │   │   ├── data/
│   │   │   │   ├── models/plant_model.dart
│   │   │   │   ├── models/garden_model.dart
│   │   │   │   ├── repositories/garden_repository_impl.dart
│   │   │   │   └── datasources/garden_local_datasource.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/plant.dart
│   │   │   │   ├── entities/garden.dart
│   │   │   │   ├── entities/growth_event.dart
│   │   │   │   ├── repositories/garden_repository.dart
│   │   │   │   └── usecases/water_garden.dart
│   │   │   └── presentation/
│   │   │       ├── providers/garden_provider.dart
│   │   │       ├── screens/garden_dashboard_screen.dart
│   │   │       ├── screens/plant_detail_screen.dart
│   │   │       ├── widgets/garden_scene.dart
│   │   │       ├── widgets/plant_widget.dart
│   │   │       ├── widgets/sky_background.dart
│   │   │       ├── widgets/care_card.dart
│   │   │       ├── widgets/health_indicators.dart
│   │   │       └── widgets/scrollable_panel.dart
│   │   │
│   │   ├── checkin/
│   │   │   ├── data/
│   │   │   │   ├── models/checkin_model.dart
│   │   │   │   └── repositories/checkin_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/checkin.dart
│   │   │   │   ├── entities/mood.dart
│   │   │   │   └── usecases/submit_checkin.dart
│   │   │   └── presentation/
│   │   │       ├── providers/checkin_provider.dart
│   │   │       ├── screens/checkin_screen.dart
│   │   │       ├── widgets/mood_selector.dart
│   │   │       ├── widgets/energy_slider.dart
│   │   │       └── widgets/sleep_selector.dart
│   │   │
│   │   ├── routines/
│   │   │   ├── data/
│   │   │   │   ├── models/routine_model.dart
│   │   │   │   ├── models/routine_step_model.dart
│   │   │   │   └── repositories/routine_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/routine.dart
│   │   │   │   ├── entities/routine_step.dart
│   │   │   │   └── usecases/run_routine.dart
│   │   │   └── presentation/
│   │   │       ├── providers/routine_provider.dart
│   │   │       ├── screens/routines_screen.dart
│   │   │       ├── screens/routine_runner_screen.dart
│   │   │       ├── screens/routine_builder_screen.dart
│   │   │       ├── widgets/routine_card.dart
│   │   │       ├── widgets/step_timer.dart
│   │   │       └── widgets/step_progress.dart
│   │   │
│   │   ├── activities/
│   │   │   ├── data/
│   │   │   │   ├── models/activity_model.dart
│   │   │   │   └── repositories/activity_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/activity.dart
│   │   │   │   ├── entities/activity_log.dart
│   │   │   │   └── usecases/log_activity.dart
│   │   │   └── presentation/
│   │   │       ├── providers/activity_provider.dart
│   │   │       ├── screens/activity_library_screen.dart
│   │   │       └── widgets/activity_tile.dart
│   │   │
│   │   ├── journal/
│   │   │   ├── data/
│   │   │   │   ├── models/journal_entry_model.dart
│   │   │   │   └── repositories/journal_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/journal_entry.dart
│   │   │   │   └── usecases/save_entry.dart
│   │   │   └── presentation/
│   │   │       ├── providers/journal_provider.dart
│   │   │       ├── screens/journal_entry_screen.dart
│   │   │       ├── screens/journal_list_screen.dart
│   │   │       └── widgets/journal_prompt_card.dart
│   │   │
│   │   ├── insights/
│   │   │   ├── data/
│   │   │   │   └── repositories/insights_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/insight.dart
│   │   │   │   ├── entities/wellness_score.dart
│   │   │   │   └── usecases/calculate_insights.dart
│   │   │   └── presentation/
│   │   │       ├── providers/insights_provider.dart
│   │   │       ├── screens/insights_screen.dart
│   │   │       ├── widgets/balance_radar_chart.dart
│   │   │       ├── widgets/activity_heatmap.dart
│   │   │       ├── widgets/growth_timeline_chart.dart
│   │   │       ├── widgets/mood_trend_chart.dart
│   │   │       ├── widgets/streak_card.dart
│   │   │       └── widgets/pattern_insight_card.dart
│   │   │
│   │   ├── social/
│   │   │   ├── data/
│   │   │   │   └── repositories/social_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/friend.dart
│   │   │   │   ├── entities/growth_circle.dart
│   │   │   │   └── usecases/visit_garden.dart
│   │   │   └── presentation/
│   │   │       ├── screens/friends_screen.dart
│   │   │       ├── screens/friend_garden_screen.dart
│   │   │       └── widgets/friend_card.dart
│   │   │
│   │   ├── achievements/
│   │   │   ├── domain/
│   │   │   │   ├── entities/achievement.dart
│   │   │   │   └── usecases/check_achievements.dart
│   │   │   └── presentation/
│   │   │       ├── screens/achievements_screen.dart
│   │   │       ├── widgets/achievement_badge.dart
│   │   │       └── widgets/achievement_modal.dart
│   │   │
│   │   └── settings/
│   │       └── presentation/
│   │           ├── screens/profile_screen.dart
│   │           ├── screens/settings_screen.dart
│   │           ├── screens/notification_settings_screen.dart
│   │           └── screens/subscription_screen.dart
│   │
│   └── shared/
│       ├── widgets/
│       │   ├── grove_button.dart          # Primary/Secondary/Ghost buttons
│       │   ├── grove_card.dart            # Standard card wrapper
│       │   ├── grove_glass_card.dart      # Glass morphism card
│       │   ├── grove_input.dart           # Text input with label
│       │   ├── grove_chip.dart            # Category chip
│       │   ├── grove_bottom_nav.dart      # Bottom navigation bar
│       │   ├── grove_app_bar.dart         # Custom app bar
│       │   ├── grove_slider.dart          # Gradient slider
│       │   ├── grove_empty_state.dart     # Illustrated empty states
│       │   ├── grove_loading.dart         # Shimmer loading skeletons
│       │   └── grove_modal.dart           # Standard modal/bottom sheet
│       └── providers/
│           ├── theme_provider.dart         # Light/dark mode + seasonal
│           └── user_provider.dart          # Current user state
│
├── test/
│   ├── unit/
│   │   ├── growth_engine_test.dart
│   │   ├── insights_calculator_test.dart
│   │   └── achievement_checker_test.dart
│   ├── widget/
│   │   ├── garden_scene_test.dart
│   │   ├── checkin_screen_test.dart
│   │   └── routine_runner_test.dart
│   └── integration/
│       └── full_checkin_flow_test.dart
│
├── pubspec.yaml
├── analysis_options.yaml
├── .env.example
└── README.md
```

---

## 9. Data Models

### Core Entities (Dart)

```dart
// === User ===
class User {
  final String id;
  final String email;
  final String displayName;
  final String? avatarUrl;
  final DateTime createdAt;
  final RhythmType rhythm;        // earlyBird, steadyRiser, nightOwl
  final int gardenerLevel;
  final int totalGrowthPoints;
}

// === Plant ===
class Plant {
  final String id;
  final String userId;
  final WellnessCategory category;  // body, mind, learn, connect, create, rest
  final PlantType plantType;         // oak, lavender, vine, rose, sunflower, moonflower
  final int growthStage;             // 0-5 (seed → mature)
  final double healthScore;          // 0.0 - 100.0
  final int currentStreak;           // consecutive days with activity
  final int longestStreak;
  final int totalActivities;
  final int level;                   // 1-25
  final DateTime lastWatered;
  final DateTime createdAt;
}

// === CheckIn ===
class CheckIn {
  final String id;
  final String userId;
  final DateTime date;
  final Mood mood;                   // radiant, good, okay, low, struggling
  final int energyLevel;             // 1-10
  final SleepQuality sleepQuality;   // poor, okay, great
  final double? hoursSlept;
  final String? note;
  final DateTime createdAt;
}

// === Activity ===
class Activity {
  final String id;
  final String name;
  final WellnessCategory category;
  final ActivityType type;           // timed, counted, boolean, journaled
  final int defaultDuration;         // seconds (for timed)
  final int defaultTarget;           // count (for counted)
  final int growthPoints;            // points awarded on completion
  final bool isCustom;
}

// === ActivityLog ===
class ActivityLog {
  final String id;
  final String userId;
  final String activityId;
  final DateTime completedAt;
  final int? duration;               // actual seconds spent
  final int? count;                  // actual count achieved
  final String? note;
  final int growthPointsEarned;
  final String? routineId;           // if completed as part of a routine
}

// === Routine ===
class Routine {
  final String id;
  final String userId;
  final String name;
  final String? description;
  final List<RoutineStep> steps;
  final int estimatedMinutes;
  final TimeOfDay preferredTime;     // morning, afternoon, evening
  final List<int> scheduledDays;     // 1-7 (Mon-Sun), empty = on-demand
  final bool isTemplate;             // pre-built vs custom
  final List<WellnessCategory> categories;
  final DateTime createdAt;
}

// === RoutineStep ===
class RoutineStep {
  final String id;
  final String activityId;
  final String name;
  final String? description;
  final int durationSeconds;
  final int sortOrder;
  final WellnessCategory category;
}

// === JournalEntry ===
class JournalEntry {
  final String id;
  final String userId;
  final DateTime date;
  final String content;              // rich text / markdown
  final String? prompt;              // the prompt used, if any
  final List<String> photoUrls;
  final List<WellnessCategory> tags;
  final Mood? linkedMood;            // from that day's check-in
  final DateTime createdAt;
  final DateTime updatedAt;
}

// === Achievement ===
class Achievement {
  final String id;
  final String name;
  final String description;
  final String iconAsset;
  final AchievementCategory category;  // consistency, diversity, depth, social, special
  final String? rewardDescription;
  final bool isUnlocked;
  final DateTime? unlockedAt;
}

// === GrowthEvent ===
class GrowthEvent {
  final String id;
  final String userId;
  final String plantId;
  final GrowthEventType type;       // activity, checkin, routine, streak, levelUp
  final int pointsEarned;
  final DateTime timestamp;
}

// === Enums ===
enum WellnessCategory { body, mind, learn, connect, create, rest }
enum Mood { radiant, good, okay, low, struggling }
enum SleepQuality { poor, okay, great }
enum RhythmType { earlyBird, steadyRiser, nightOwl }
enum ActivityType { timed, counted, boolean, journaled }
enum PlantType { oak, lavender, vine, rose, sunflower, moonflower }
enum AchievementCategory { consistency, diversity, depth, social, special }
enum GrowthEventType { activity, checkin, routine, streak, levelUp, bloom }
```

---

## 10. Navigation Map

```
App Launch
  ├── (not authenticated) → Auth Flow
  │     ├── /login
  │     └── /register
  │
  ├── (first time) → Onboarding Flow
  │     ├── /onboarding/welcome
  │     ├── /onboarding/seeds
  │     ├── /onboarding/rhythm
  │     └── /onboarding/preview
  │
  └── (authenticated) → Main Shell (Bottom Navigation)
        │
        ├── Tab 1: /garden (Garden Dashboard)
        │     └── /garden/plant/:id (Plant Detail)
        │
        ├── Tab 2: /checkin (Daily Check-In)
        │
        ├── Tab 3: /routines (Routine List)
        │     ├── /routines/:id/run (Routine Runner — fullscreen)
        │     ├── /routines/new (Routine Builder)
        │     └── /routines/:id/edit (Edit Routine)
        │
        ├── Tab 4: /insights (Insights Dashboard)
        │     └── /insights/patterns (Detailed Patterns)
        │
        └── Tab 5: /profile (Profile & Settings)
              ├── /profile/settings
              ├── /profile/notifications
              ├── /profile/subscription
              ├── /profile/achievements
              ├── /profile/journal (Journal List)
              │     └── /profile/journal/:id (Journal Entry)
              │     └── /profile/journal/new (New Entry)
              ├── /profile/friends (Friends List)
              │     └── /profile/friends/:id/garden (Friend's Garden)
              └── /profile/activity-library (Browse Activities)

Modals / Overlays (appear over any screen):
  - Achievement Unlocked modal
  - Quick activity log bottom sheet
  - Plant bloom celebration overlay
```

---

## 11. Animations & Micro-Interactions

### Plant Animations (Rive / Lottie)

| Animation | Trigger | Description |
|-----------|---------|-------------|
| **Idle sway** | Always | Gentle left-right sway on each plant, 3-4 second cycle, subtle |
| **Growth pulse** | Activity completed | Plant briefly glows with category color, then grows slightly |
| **Rain watering** | Check-in submitted | Soft rain falls across garden for 2 seconds, plants perk up |
| **Bloom burst** | Streak milestone | Flowers/leaves burst open with particle effect |
| **Wilt droop** | 2+ days inactive | Plant gradually droops, color desaturates by 20% |
| **Recovery** | Activity after wilt | Plant slowly straightens, color restores over 1 second |
| **Fireflies** | Night theme / Rest high | 3-4 warm golden dots drift lazily among plants |
| **Butterflies** | Body + Mind both high | Small butterfly follows a looping path between plants |
| **Level up** | Plant reaches new level | Golden ring expands from plant base, sparkle particles |
| **Celebration** | Achievement unlocked | Confetti-like leaf particles, golden glow |

### UI Micro-Interactions

| Element | Interaction | Animation |
|---------|-------------|-----------|
| **Care cards** | Tap checkbox | Checkbox fills with category color, card briefly lifts (scale 1.02) |
| **Mood selector** | Tap mood | Selected mood scales up 1.2x, gains colored ring, others dim to 60% opacity |
| **Energy slider** | Drag | Gradient color follows thumb position, value label follows above |
| **Bottom nav** | Switch tab | Active icon scales up with spring physics, dot slides underneath |
| **Cards** | Scroll into view | Fade up + slide from 20px below, 300ms, staggered by index |
| **Charts** | Appear | Data animates in from zero to actual values, 600ms ease-out |
| **Routine step** | Complete | Checkmark draws in (stroke animation), step fades to completed state |
| **Pull to refresh** | Pull down | Small watering can animation instead of standard spinner |
| **Page transitions** | Navigate | Shared element transition for plant icons, fade-through for content |

---

## 12. Backend — Supabase Configuration

### Why Supabase

- **Auth**: Email/password + Google + Apple Sign-In, magic links
- **Database**: PostgreSQL with row-level security (RLS)
- **Storage**: Photo uploads for journal entries and avatars
- **Realtime**: Live updates for social features (garden visits, encouragement)
- **Edge Functions**: Server-side logic for achievement checking, insight generation
- **Free Tier**: Generous free tier for development and early users

### Database Tables (Supabase/PostgreSQL)

```sql
-- Users (extends Supabase auth.users)
CREATE TABLE profiles (
  id UUID REFERENCES auth.users PRIMARY KEY,
  display_name TEXT NOT NULL,
  avatar_url TEXT,
  rhythm_type TEXT NOT NULL DEFAULT 'steadyRiser',
  gardener_level INT NOT NULL DEFAULT 1,
  total_growth_points INT NOT NULL DEFAULT 0,
  timezone TEXT NOT NULL DEFAULT 'America/New_York',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Plants
CREATE TABLE plants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  category TEXT NOT NULL,          -- body, mind, learn, connect, create, rest
  plant_type TEXT NOT NULL,        -- oak, lavender, vine, rose, sunflower, moonflower
  growth_stage INT NOT NULL DEFAULT 0,
  health_score NUMERIC(5,2) NOT NULL DEFAULT 50.00,
  current_streak INT NOT NULL DEFAULT 0,
  longest_streak INT NOT NULL DEFAULT 0,
  total_activities INT NOT NULL DEFAULT 0,
  level INT NOT NULL DEFAULT 1,
  last_watered TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Check-ins
CREATE TABLE checkins (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  date DATE NOT NULL,
  mood TEXT NOT NULL,
  energy_level INT NOT NULL CHECK (energy_level BETWEEN 1 AND 10),
  sleep_quality TEXT,
  hours_slept NUMERIC(3,1),
  note TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, date)
);

-- Activities (library)
CREATE TABLE activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,  -- NULL for system defaults
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  activity_type TEXT NOT NULL,     -- timed, counted, boolean, journaled
  default_duration INT,            -- seconds
  default_target INT,
  growth_points INT NOT NULL DEFAULT 10,
  is_system BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Activity Logs
CREATE TABLE activity_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  activity_id UUID REFERENCES activities(id) NOT NULL,
  plant_id UUID REFERENCES plants(id),
  completed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  duration INT,
  count INT,
  note TEXT,
  growth_points_earned INT NOT NULL DEFAULT 0,
  routine_id UUID REFERENCES routines(id)
);

-- Routines
CREATE TABLE routines (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  estimated_minutes INT NOT NULL,
  preferred_time TEXT,             -- morning, afternoon, evening
  scheduled_days INT[],            -- {1,2,3,4,5} for weekdays
  is_template BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Routine Steps
CREATE TABLE routine_steps (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  routine_id UUID REFERENCES routines(id) ON DELETE CASCADE NOT NULL,
  activity_id UUID REFERENCES activities(id),
  name TEXT NOT NULL,
  description TEXT,
  duration_seconds INT NOT NULL,
  sort_order INT NOT NULL,
  category TEXT NOT NULL
);

-- Journal Entries
CREATE TABLE journal_entries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  date DATE NOT NULL,
  content TEXT NOT NULL,
  prompt TEXT,
  photo_urls TEXT[],
  tags TEXT[],
  linked_mood TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Growth Events (event log for all growth points)
CREATE TABLE growth_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  plant_id UUID REFERENCES plants(id) NOT NULL,
  event_type TEXT NOT NULL,
  points_earned INT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Achievements
CREATE TABLE user_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  achievement_key TEXT NOT NULL,   -- maps to app-defined achievement catalog
  unlocked_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, achievement_key)
);

-- Friendships
CREATE TABLE friendships (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  friend_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending',  -- pending, accepted
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, friend_id)
);

-- Row Level Security: every table enforces user_id = auth.uid()
```

---

## 13. Monetization

### Free Tier (Grove Seed)
- Up to 3 wellness areas (plants)
- Daily check-in
- 3 pre-built routines
- Basic insights (7-day view)
- Journal (up to 3 entries/week)
- 5 achievements

### Premium Tier — **Grove Bloom** ($4.99/month or $39.99/year)
- All 6 wellness areas
- Unlimited custom routines + routine builder
- Full analytics (30/90/365-day views, all charts)
- Unlimited journal entries with photos
- All achievements + garden decorations
- Social features (garden visits, growth circles)
- AI-powered pattern insights
- Custom plant varieties (cosmetic)
- Priority seasonal content
- Health app integration (Apple Health / Google Fit)

### Why $4.99/month
- Finch charges $5/month for less
- Fabulous charges $12/month and has worse reviews
- $4.99 is the sweet spot for wellness apps — affordable but sustainable
- Annual discount (33% off) incentivizes commitment

---

## 14. Development Phases

### Phase 1: Foundation (Weeks 1-2)
- [ ] Flutter project scaffolding with clean architecture
- [ ] Theme system (light + dark mode, all design tokens from Section 4)
- [ ] Navigation setup with GoRouter
- [ ] Supabase project creation, auth integration
- [ ] Shared widget library (GroveButton, GroveCard, GroveInput, etc.)
- [ ] Bottom navigation shell

### Phase 2: Onboarding + Auth (Weeks 2-3)
- [ ] Login / Register screens
- [ ] Onboarding flow (4 screens from Section 5)
- [ ] Seed selection → plant creation
- [ ] Rhythm selection → profile setup
- [ ] Garden preview with initial seedlings

### Phase 3: The Garden (Weeks 3-5)
- [ ] Garden dashboard screen with illustrated plants
- [ ] Plant rendering (6 plant types × 6 growth stages)
- [ ] Rive/Lottie plant animations (idle sway, growth)
- [ ] Sky background with time-of-day gradient
- [ ] Scrollable bottom panel with care cards
- [ ] Plant detail screen with health ring and timeline

### Phase 4: Daily Check-In (Weeks 5-6)
- [ ] Check-in flow (mood, energy, sleep, note)
- [ ] Garden watering animation on submit
- [ ] Growth point distribution logic
- [ ] Check-in history storage
- [ ] Daily prompt rotation

### Phase 5: Activities & Habits (Weeks 6-7)
- [ ] Activity library (pre-built + custom)
- [ ] Activity logging (timed, counted, boolean, journaled)
- [ ] Quick-log bottom sheet
- [ ] Activity → growth point → plant update pipeline
- [ ] Streak calculation and tracking

### Phase 6: Routines (Weeks 7-9)
- [ ] Routine list screen
- [ ] Routine runner (fullscreen immersive timer)
- [ ] Pre-built routine templates
- [ ] Custom routine builder (drag-and-drop steps)
- [ ] Routine scheduling and reminders
- [ ] Routine completion → growth point distribution

### Phase 7: Journal (Weeks 9-10)
- [ ] Journal entry creation with rich text
- [ ] Photo attachment from camera/gallery
- [ ] Category tagging
- [ ] Journal list with calendar view
- [ ] Daily prompts
- [ ] "On This Day" retrospective

### Phase 8: Insights (Weeks 10-12)
- [ ] Balance radar chart (fl_chart)
- [ ] Activity heatmap
- [ ] Growth timeline charts per plant
- [ ] Mood trend analysis
- [ ] Streak dashboard
- [ ] AI pattern detection (edge function)
- [ ] Pattern insight cards

### Phase 9: Social & Achievements (Weeks 12-13)
- [ ] Achievement system with 20+ achievements
- [ ] Achievement unlocked modal with celebration animation
- [ ] Garden decorations (earned items placed in garden)
- [ ] Friend connections
- [ ] Garden visits (read-only view of friend's garden)
- [ ] Encouragement ("send sunshine")

### Phase 10: Polish & Launch (Weeks 13-15)
- [ ] Seasonal theme system
- [ ] Health app integration (Apple Health / Google Fit)
- [ ] Push notifications (local)
- [ ] Performance optimization
- [ ] Widget/unit/integration tests
- [ ] App store screenshots and listing
- [ ] Landing page

---

## 15. Competitive Positioning

| Feature | Grove | Finch | Fabulous | Habitica | Forest | Headspace |
|---------|-------|-------|----------|----------|--------|-----------|
| Multi-dimensional wellness | 6 areas | 1 pet | Routines only | RPG quests | Focus only | Meditation only |
| Visual metaphor | Living garden | Virtual bird | Abstract | Pixel RPG | Single tree | None |
| Intrinsic motivation | Garden care | Pet care | Coach model | XP/Gold | Tree growth | Guided audio |
| Custom routines | Yes | No | Limited | No | No | Curated only |
| Journal | Full-featured | Prompted | No | No | No | No |
| Data insights | Radar + heatmap + patterns | Basic | Basic streak | Stats page | Session log | Minutes tracked |
| Flexible scheduling | Any frequency | Daily | Daily only | Daily | Per session | Per session |
| Social | Garden visits, circles | Shared town | None | Parties | Leaderboard | None |
| Design quality | Organic + modern | Cute/childlike | Cluttered | Retro pixel | Minimal | Clean/corporate |
| Free tier | 3 areas, full core | Limited | 3 habits | Full (ads) | Limited | Very limited |
| Price (premium) | $4.99/mo | $5/mo ($80/yr) | $12/mo | $5/mo | $4/mo | $13/mo |
| Platform | iOS + Android (Flutter) | iOS + Android | iOS + Android | iOS + Android + Web | iOS + Android | iOS + Android |

---

## 16. Stitch Workflow Guide

### How to Use This Context with Stitch MCP

**Step 1: Establish Design Context**
Feed Section 4 (Stitch Design DNA) as the design context. This sets your colors, fonts, spacing, and component tokens for ALL subsequent screen generations.

**Step 2: Generate Screens Sequentially**
Start with Screen 01 (Splash) and work through Screen 15 (Dark Dashboard). Each prompt in Section 5 is self-contained but references the shared design DNA.

**Step 3: Extract and Reuse**
After generating your first screen, use `extract_design_context` on it to create a Stitch-native design context. Feed that context into subsequent `generate_screen_from_text` calls for visual consistency.

**Step 4: Iterate Per Screen**
Each screen prompt can be modified. Add detail, change copy, adjust layout. The prompts are starting points.

**Step 5: Export to Flutter**
Use `fetch_screen_code` to get the HTML/CSS for each generated screen. Translate the layout, colors, and component structure into Flutter widgets. The Design DNA maps directly to your `app_theme.dart`, `app_colors.dart`, and `app_typography.dart` files.

### Prompt Tips for Best Stitch Results

1. **Always include dimensions** — end every prompt with "Dimensions: 390x844 mobile"
2. **Specify exact colors** — use hex codes, not just "green"
3. **Name fonts explicitly** — "DM Serif Display 28px" not just "serif heading"
4. **Describe layout spatially** — "TOP 60%", "24px below", "centered horizontally"
5. **Include content** — real text, not "lorem ipsum"
6. **Describe state** — "show the 'Good' mood selected with a 2px ring"
7. **Set the mood** — "The overall feeling is calm, natural, and inviting"

---

*This document is the complete context package for building Grove. Every design token, screen specification, data model, and architectural decision is documented to enable efficient development with Stitch MCP for UI generation and Antigravity for implementation.*
