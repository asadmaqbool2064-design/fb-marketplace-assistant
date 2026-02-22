# fb-marketplace-assistant

Hybrid Facebook Marketplace Assistant Tool.

## What this automation does
Running `run_marketplace_automation.bat` performs the following workflow:

1. Opens Google Chrome to Facebook login.
2. Pauses so you can log in manually, then resumes after you press Enter.
3. Opens Facebook Marketplace.
4. Starts a new listing (`Create new listing` -> `Item for sale`).
5. Uses CSV data to populate each listing form with keyboard navigation.
6. Leaves every completed listing tab open.
7. Opens a new tab and repeats for each remaining CSV row.
8. Stops after all rows are filled so you can manually upload images and publish.

## Files
- `run_marketplace_automation.bat` - launcher you double-click.
- `marketplace_automation.ps1` - PowerShell automation script.
- `listings.csv` - input file (headers must be `Title,Price,Description,Location`).

## Usage
1. Edit `listings.csv` and add your records.
2. Close extra Chrome windows/tabs that may steal focus.
3. Double-click `run_marketplace_automation.bat`.
4. Log in to Facebook manually when Chrome opens.
5. Return to the command window and press Enter to continue.

## Notes
- This flow relies on Facebook UI tab order and may require small timing/tab adjustments if Facebook changes layout.
- Keep Chrome in the foreground while automation is running.
