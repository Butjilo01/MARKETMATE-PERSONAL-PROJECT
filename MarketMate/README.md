<h1 align="center">MarketMate</h1>

<p align="center">
Efficient Inventory & Vendor Management
</p>

MarketMate is a specialized SwiftUI application designed to streamline business operations.  
It provides real-time analytics, inventory tracking, and vendor profile management, helping business owners make data-driven decisions through high-fidelity charts and automated PDF reporting.

---

## Requirements

| Category | Minimum Version |
| :--- | :--- |
| **iOS** | iOS 17.0+ |
| **Xcode** | Xcode 15.0+ |
| **Swift** | Swift 5.9+ |

---

## Third-Party Dependencies

MarketMate aims for a lightweight footprint, utilizing Apple's native frameworks wherever possible.

Current dependencies include:

- **Swift Charts** — Used for rendering financial growth and performance metrics.
- **SwiftUI ImageRenderer** — Used for generating high-quality PDF tax and sales reports.

> **Note:** Ensure you have **"File Sharing"** and **"Supports opening documents in place"** enabled in `Info.plist` for PDF export functionality.

---

## Getting Started

### Installation

1. **Clone the repository**

```bash
git clone https://github.com/your-username/MarketMate.git
```
2. **Open the project**

Navigate to the project folder and open:

MarketMate.xcodeproj

3. **Setup**

Select an iPhone Simulator (iPhone 15 or later recommended).

4. **Build and Run**

Press:

to compile and launch the app.

5. **Permissions**

Allow access to Files to test the PDF export feature.

### Permissions

Allow access to Files to test the PDF export feature.

### 🛠 Project Structure

```
MarketMate
│
├── Views/        # SwiftUI view files (AnalyticsView, DashboardView, etc.)
├── Models/       # Data models such as ProfitMetric
├── Resources/    # Assets, icons, and configuration
└── Services/     # Business logic and analytics calculations
```

## Features

### 📊 Dynamic Analytics
Visual representation of revenue vs. profit using Swift Charts.

### 📄 PDF Reporting
One-tap generation of "MarketMate Central" sales reports.

### 🌙 Dark Mode Support
Fully compatible with system appearance settings.

## Confidentiality Notice

This software and its generated reports are intended for internal business use only.


---