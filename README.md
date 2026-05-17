# PyAutoGUI Framework for Windows App Automation

> A structured automation framework for image-based testing of Windows desktop
> applications — solving the reliability and maintenance challenges that come with
> UI-level automation on non-web platforms.

---

## The problem with Windows app automation

Web automation has Selenium. Mobile has Appium. But Windows desktop applications —
especially enterprise tools without accessible UI elements — are notoriously hard to
automate reliably.

Common issues with image-based Windows automation:
- **Fragility** — tiny UI changes break scripts
- **Resolution dependency** — scripts fail across different screen sizes
- **No element locators** — you can't use XPath or CSS selectors
- **Timing issues** — apps load at different speeds, causing missed clicks
- **Maintenance overhead** — image templates go stale quickly

This framework addresses all of these systematically.

---

## What this framework provides

### Structured approach to image-based automation

Rather than writing raw PyAutoGUI calls scattered across scripts, this framework
wraps PyAutoGUI into reusable, maintainable keyword libraries using Robot Framework
as the execution layer — organised across `.robot`, `.resource`, and keyword files
for clean separation of concerns and long-term maintainability.

### Key capabilities

| Problem | Solution in this framework |
|---|---|
| Resolution & screen size differences | Dynamic resolution-aware execution mechanism |
| Fragile image matching | Configurable confidence threshold matching per element |
| Timing failures | Dynamic wait strategy — waits adapt to system response |
| Script maintenance | Centralised reusable keyword library |
| Code organisation | Structured robot + resource + keyword file architecture |

---

## Architecture

```
Robot Framework (test layer — .robot files)
        │
        ▼
Resource Files (.resource — reusable test data + variables)
        │
        ▼
Custom Keyword Library (reusable keywords — abstraction layer)
        │
        ├── resolution_aware_click(template, confidence)
        ├── dynamic_wait_for_element(template, timeout)
        ├── threshold_match(template, threshold)
        ├── safe_type(text)
        └── capture_on_failure()
        │
        ▼
PyAutoGUI (execution layer)
        │
        ▼
Windows Desktop Application (any resolution / screen size)
```

---

## Core innovations

### 1. Resolution-independent execution

The biggest challenge in Windows desktop automation is that scripts written on one
screen break on another. This framework introduced a dynamic resolution mechanism —
scripts detect the current screen resolution at runtime and adapt coordinates and
image search regions accordingly. The same script runs reliably across all screen
sizes and display configurations.

### 2. Dynamic waits

Static sleep-based waits are replaced with dynamic wait logic — the framework
polls for the expected UI state at defined intervals and proceeds only when the
condition is met or times out gracefully. This makes scripts faster on fast machines
and reliable on slow ones.

### 3. Confidence threshold matching

All image matching uses configurable confidence thresholds rather than exact pixel
matching. Each element type has a tuned threshold — higher for critical actions,
lower for presence checks — reducing both false positives and missed matches.

### 4. Robot + Resource + Keyword file structure

Scripts are organised into three layers:
- **`.robot` files** — test cases and suites, readable by non-developers
- **`.resource` files** — shared variables, test data, and configuration
- **Custom keyword files** — reusable PyAutoGUI keyword implementations

This separation means test cases stay clean and readable, and changes to automation
logic only need to happen in one place.

---

## Tech stack

| Layer | Tool |
|---|---|
| Test execution | Robot Framework (.robot files) |
| Shared resources | Resource files (.resource) |
| Keyword layer | Custom reusable keyword library |
| Automation engine | PyAutoGUI |
| Language | Python |
| Reporting | Robot Framework built-in HTML reports |

---

## When to use this

✅ Enterprise Windows desktop apps with no web interface
✅ Apps where element locators are not accessible
✅ Legacy tools that can't be instrumented
✅ Hybrid workflows mixing web + desktop automation

❌ Web applications (use Selenium instead)
❌ Apps with accessible UI elements (use a proper locator strategy)

---

## Status

- ✅ Framework established and in use
- ✅ Integrated with Robot Framework test suites
- 🔄 Exploring AI-assisted image template generation for maintenance reduction

---

## Author

**Jagadeesh Thangavel** — QA Engineer | AI Automation Architect | PLM Testing Specialist
[LinkedIn](https://www.linkedin.com/in/jagadeesh-thangavel/)
