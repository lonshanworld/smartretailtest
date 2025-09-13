# Smart Retail Flutter App Blueprint

## Overview
This document outlines the architecture, features, and development plan for the "Smart Retail" Flutter application. It serves as a living document, tracking the project's progress from initialization to completion.

## Architectural Decisions
- **Framework:** Flutter for cross-platform development (iOS, Android, Web).
- **State Management & Routing:** GetX for reactive state management, dependency injection, and simplified navigation.
- **Local Persistence (Offline-First):** Isar database for fast, efficient, and easy-to-use local data storage.
- **Secure Storage:** `flutter_secure_storage` for securely persisting sensitive data like authentication tokens.
- **API Communication:** `GetConnect` (part of the GetX ecosystem) for handling all HTTP requests.
- **Project Structure:** A feature-driven directory structure (`lib/app/modules`) for organization and scalability.

---

## Implemented Features (Current State)

### 1. Project Foundation
- **Core Dependencies:** `get`, `isar`, and `flutter_secure_storage` are integrated.
- **Directory Structure:** A clean, feature-based structure is in place.

### 2. Data Layer
- **Data Models:** All 24 data models are defined and ready for use with the Isar database.
- **Local Database (`LocalDbService`):** Isar service is configured to manage the local database schema.
- **API Communication (`ApiService`):** `GetConnect` service is set up for network communication.

### 3. Authentication & Session Management
- **`AuthService`:** Manages user authentication state, including secure token storage and retrieval.
- **Splash Screen:** Directs users to the appropriate screen (Home or Login) based on their authentication status.
- **Login UI:** A responsive login screen with a controller to handle user credentials.

### 4. Home Module
- **`HomeScreen`:**
  - Serves as the main entry point after login.
  - Features a `BottomNavigationBar` for easy navigation between the `Dashboard`, `Inventory`, and `Reports` sections.
- **`Dashboard` Widget:**
  - A visually organized dashboard UI has been created as the main view of the home screen.
  - It includes a personalized welcome message.
  - A `GridView` displays key performance indicators (KPIs) using `StatCard` widgets (currently with placeholder data).
  - A `ListView` shows recent application activity (currently with placeholder data).
- **`HomeController`:** Manages the state for the `HomeScreen`, including the `BottomNavigationBar`'s selected tab.

### 5. App Initialization & Routing
- **Service Initialization:** Core services are initialized on app startup.
- **Routing:** GetX routes are defined for all major screens, with the initial route set to the splash screen.

---

## Next Steps

1.  **Integrate Real Data into Dashboard:**
    - Fetch the authenticated user's name from the `AuthService` and display it in the welcome message on the `Dashboard`.
    - Connect the `StatCard` widgets on the dashboard to the `LocalDbService` to display real-time data summaries (e.g., total sales, new customers).
    - Populate the "Recent Activity" list with actual data from the local database.

2.  **Implement Core Modules:**
    - Begin full development of the `Inventory` and `Reports` modules.
    - Each module will follow the established GetX pattern (Screen, Controller, Bindings) and provide full CRUD functionality where applicable.

3.  **Data Synchronization:**
    - Implement the background synchronization logic to push local changes to the backend and pull updates, ensuring data consistency.
