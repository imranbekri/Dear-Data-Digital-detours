# Digital Detours

## About the Project

Digital Detours is my Dear Data project for the Creative Coding module at City St George's, University of London.

My project investigates how planned phone use can turn into unexpected distractions. I am collecting data from my own phone-use sessions to explore the relationship between what I originally intended to do, how long I spent on my phone, and whether I became distracted.

The aim is to turn these everyday observations into a visual representation using Processing (Java mode).

## Data Collection

I record individual phone-use sessions based on my actual phone activity.

**Current progress:**
- **90 individual observations** recorded (observed)
- **31 numbered collection days** recorded for observations 1–90
- Observations 63–84 cover 19–26 November 2026. The provenance field reflects my confirmation that the sessions were directly observed; session details and completion status were confirmed retrospectively.
- Part 1 target of 25 observations achieved
- Final project target: 100 observations

My data is stored in `DigitalDetours/data/observations.csv`.

### Data Fields

Each observation contains 12 fields:

| Field | Description |
|---|---|
| `id` | Unique observation number |
| `day` | Numbered day of data collection |
| `period` | Time of day: AM, PM, EVE or unknown |
| `intended` | Original purpose of using my phone |
| `ended` | Category of activity at the end of the session |
| `detour` | Whether a distraction occurred (yes/no) |
| `minutes` | Total session duration in minutes |
| `completed` | Whether the intended task was completed |
| `provenance` | How the observation was obtained |
| `start_app` | Application used at the beginning |
| `end_app` | Application used at the end |
| `detour_minutes` | Time spent on the distraction |


## Processing Visualisation

The sketch uses Processing (Java mode) to load the local CSV and represent each phone-use observation as a single shape. The observations are displayed in ID order, in a ten-column grid designed to accommodate 100 sessions.

### Visual Design

| Visual property | Meaning |
|---|---|
| Circle | Entertainment |
| Square | Information |
| Triangle | Communication |
| Red | Session with a detour |
| Green | Session without a detour |
| Shape size | Session duration, scaled and constrained to 8–25 pixels |
| ID label | Unique observation number |

The activity category represents the original intended purpose of each session. The two-part legend explains the colours and shapes. The statistics panel at the bottom automatically calculates the observation count, detour count, non-detour count and total session minutes from the loaded data.

### Object-Oriented Coding

- The custom `PhoneSession` class stores the observation ID, duration, starting app, ending app, detour status and intended category.
- Its constructor initialises the fields for each session.
- In `setup()`, the sketch loads the CSV, creates one object per observation and stores the objects in a `PhoneSession[]` array.
- In `draw()`, a loop calls each object's `display(x, y)` method to render its shape and ID label.
- The `getCircleSize()` method calculates the size based on duration.
- Missing data files and missing sequential observation IDs are checked before drawing.

### Creative Development — SCAMPER

- **Substitute:** Replace identical circles with distinct geometric shapes to distinguish activity categories.
- **Combine:** Combine shape, colour and size to encode several variables in one symbol, and combine individual observations with an overall statistics panel.
- **Modify:** Vary symbol size according to session duration.
- **Rearrange:** Organise observations into ten columns in ID order, allowing up to 100 sessions to be compared in a consistent layout.

These choices help reveal patterns while keeping individual observations identifiable.

## Project Structure

```text
DigitalDetours/
├── DigitalDetours.pde
└── data/
    └── observations.csv
```

The `.pde` file contains the Processing sketch, while the `.csv` file contains my collected observations.

## How to Run

1. Download or clone this GitHub repository.
2. Open `DigitalDetours/DigitalDetours.pde` in Processing.
3. Make sure Processing is set to **Java mode**.
4. Check that `observations.csv` is inside the sketch's `data` folder.
5. Press **Run** to launch the visualisation.

The sketch reads the CSV using Processing's `loadTable()` function.

## Development Progress

- Collected and organised 90 individual phone-use observations across 31 numbered collection days.
- Built a 12-field CSV dataset and stored the project on GitHub.
- Implemented the `PhoneSession` class, constructor, object array and display method.
- Added category-specific shapes, detour colours, duration-based sizing and observation labels.
- Added a colour and shape legend and a dynamically calculated statistics panel.

### Remaining Work

- Collect 10 additional observations to reach 100.
- Test and refine the final 100-observation visualisation.
- Prepare the SCAMPER explanation and individual demonstration.
- Submit the final sketch on Moodle.
