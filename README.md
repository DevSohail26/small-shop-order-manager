# Small Shop Order Manager

An unpublished Flutter portfolio project by **M Sohail Abbas Kalyar** (Sargodha, Pakistan).
This is a complete starter app with sample data and in-memory state. It is **not
published on the Play Store** and has no backend — data resets when the app restarts.

## Problem

Small shops in Pakistan receive orders on WhatsApp and phone calls, write them in copy registers, and lose track of stock, delivery status and daily sales.

## Features

- Dashboard with orders today, pending orders, low-stock alerts and sales total
- Product stock strip with low-stock highlighting
- Customer orders with status: New, Preparing, Delivered, Cancelled
- Search orders by customer, product or phone
- Filter orders by status
- Add orders with stock checking — stock decreases automatically
- Cancelling or deleting an order restores stock
- Material 3 design with light and dark mode

## Screenshots

Screenshots to be added after running on a device.

## Tech Stack

- Flutter
- Dart
- Material 3 (seed-colour theme, light and dark mode)

No external packages beyond Flutter itself and `cupertino_icons`.

## How to Run

```bash
flutter pub get
flutter run
```

## Project Structure

```text
lib/main.dart                  Complete app (UI, sample data, state)
test/widget_test.dart          Basic widget test
docs/VIBE_CODING_NOTES.md      Extension prompts and manual test checklist
```

## Roadmap

- Local database with Drift for permanent storage
- WhatsApp order message import
- Customer ledger (udhaar) tracking
- Urdu localisation
- Daily sales report export

## Author

**M Sohail Abbas Kalyar** — Computer Science Teacher & Lab In-Charge,
Flutter/Dart Developer, MS IT in progress (Quantum-Safe Cybersecurity), Sargodha.

- Email: muhammad.sohail.abbas.kalyar@gmail.com
- LinkedIn: https://www.linkedin.com/in/msohailabbaskalyar/
- Medium: https://medium.com/@msohailabbaskalyar
