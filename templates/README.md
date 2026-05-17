# Image Templates

This folder holds the PNG image templates used by PyAutoGUI for screen element matching.
Each template is a cropped screenshot of a specific UI element captured at the reference resolution.

## Naming convention

```
<module>_<element>_<state>.png
```

| Example | Meaning |
|---|---|
| `login_screen.png` | Full login screen reference |
| `login_button.png` | Login button — default state |
| `login_button_hover.png` | Login button — hover state (if needed) |
| `dashboard_header.png` | Dashboard header bar |
| `login_error_banner.png` | Error banner shown on failed login |

## How to capture a template

1. Open the application at the reference resolution (1920×1080 recommended)
2. Navigate to the UI element
3. Take a screenshot (Win + Shift + S or any capture tool)
4. Crop tightly around the element — avoid extra whitespace or surrounding UI
5. Save as PNG into this folder using the naming convention above

## Confidence thresholds by element type

| Element type | Recommended confidence | Variable in common.resource |
|---|---|---|
| Critical action buttons | 0.92 | `${CONFIDENCE_HIGH}` |
| Input fields, headers | 0.85 | `${CONFIDENCE_MEDIUM}` |
| Presence / visibility checks | 0.75 | `${CONFIDENCE_LOW}` |

## Resolution note

Templates captured at 1920×1080 work reliably across most enterprise workstation
configurations. If tests run on a different resolution, the dynamic resolution
mechanism in `pyautogui_keywords.py` adjusts search regions automatically.
