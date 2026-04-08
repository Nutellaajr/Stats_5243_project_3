# stat5243proj3

An R Shiny quiz app with 20 multiple-choice questions and randomized condition assignment.

## What the app does

- Shows a welcome screen, then starts a 20-question quiz.
- Randomly assigns each user session to one of two conditions (implemented in server.R):
  - **Version A** (`quiz_version` = `A` in GA4): realtime feedback shown (timer + running score)
  - **Version B** (`quiz_version` = `B`): no realtime feedback
- Shows a final completion screen with:
  - total time taken
  - total correct answers

## Project Structure (Shiny)

- `app.R` - app entrypoint; loads modules and runs `shinyApp()`
- `R/questions.R` - question bank and choice labels
- `R/helpers.R` - time formatting function
- `R/ui.R` - UI layout and styles
- `R/server.R` - backend server logic (state, random assignment, rendering different pages, answer handling)

## Run locally

1. Install required packages (once):

```r
install.packages(c("shiny", "rsconnect"))
```

2. Run the app from the project root:

```r
shiny::runApp()
```

## Deploy to shinyapps.io

1. Install/load `rsconnect`:

```r
install.packages("rsconnect")
library(rsconnect)
```

2. Authenticate your account (replace placeholders):

```r
rsconnect::setAccountInfo(
  name = "YOUR_ACCOUNT_NAME",
  token = "YOUR_TOKEN",
  secret = "YOUR_SECRET"
)
```

3. Deploy from project root:

```r
rsconnect::deployApp(appDir = ".")
```

After deployment, `rsconnect` prints your app URL.

## Google Analytics 4:

1. Create a **GA4** property and a **Web** data stream. Copy the **Measurement ID** (looks like `G-XXXXXXXXXX`).

2. On **shinyapps.io**: your app → **Settings** → **Vars** → add:
   - **`GA_MEASUREMENT_ID`** = `G-XXXXXXXXXX`

3. Redeploy the app (or restart). If the variable is **missing**, the app checks **`HARDCODED_GA_MEASUREMENT_ID`** in `R/google_analytics.R` — you can paste your `G-…` there instead of using Vars.

4. When a participant **finishes** all questions, the **browser** sends one GA4 event named by condition (so **Explore works without** the `Quiz version` custom dimension):

| Event name | Meaning |
|------------|---------|
| `quiz_complete_A` | Version **A** (realtime feedback bar shown) |
| `quiz_complete_B` | Version **B** (no feedback bar) |

Each of those events also includes parameters: `quiz_version`, `score_correct`, `duration_seconds`, `max_score` (same names as before; optional custom dimensions/metrics).

5. **Easiest view:** **Reports → Engagement → Events** — you should see **`quiz_complete_A`** and **`quiz_complete_B`** as separate rows. **Explore:** put **Event name** in **Rows**, **Event count** in **Values** (no filter needed to see A vs B, or filter with **matches regex** `quiz_complete_`).

Older data may still show legacy **`quiz_complete`** if you collected hits before this change.

**Note:** Browsers with strict ad blockers may block `googletagmanager.com`; results can be under-counted compared to true completions.

## Notes

- Questions are currently text-only.