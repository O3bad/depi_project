# noon KSA Clone — Flutter

A pixel-faithful Flutter conversion of the Noon Saudi Arabia e-commerce UI (React → Flutter),
built with Clean Architecture, BLoC/Cubit, and flutter_animate.

---

1. Overview
1.1 Purpose
This document provides a comprehensive software project specification, serving as the single authoritative reference for the development team, stakeholders, lecturers, and evaluators. It establishes the system's goals, constraints, design decisions, and quality targets prior to implementation.

1.2 Scope
•	Defines what the system will and will not do
•	Covers the full design lifecycle from requirements to deployment planning
•	Serves as the artefact baseline for all subsequent phases (implementation, testing, and presentation)
•	Boundaries: this document stops at the System Analysis & Design phase boundary; source code, executable files, and test reports are out of scope here

1.3 Stakeholders
Stakeholder	Role	Interest / Expectation
End Users	Primary consumers of the system	Reliable, intuitive, fast interface
System Administrators	Manage users & configurations	Audit trails, admin panel, uptime
Project Team (Developers)	Build and maintain the system	Clear specs, modular design
Lecturer / Evaluator	Assess project quality	Complete documentation & working demo
IT Operations	Deploy and monitor	CI/CD pipeline, observability tooling
Sponsor / Client	Fund and approve scope	On-time delivery, KPI achievement

1.4 Success Criteria (KPIs)
KPI	Target	Measurement Method
API response time (p95)	< 300 ms	APM tooling (Datadog / New Relic)
System uptime	≥ 99.5% per month	Uptime monitoring (Uptime Robot)
User adoption rate	≥ 70% active users after 30 days	Analytics dashboard
Critical bug resolution	< 24 hours	Bug tracker SLA
Test coverage	≥ 80% on core modules	CI/CD code coverage report
Documentation completeness	100% sections submitted before deadline	GitHub repository audit


2. Requirements
2.1 Functional Requirements
User Roles
Role	Description	Key Permissions
Guest	Unauthenticated visitor	Browse public content, register
Registered User	Authenticated end user	Full feature access, profile management
Administrator	System manager	User management, configuration, reports
Super Admin	Platform owner	All permissions, system settings

Core Features
•	FR-01 Authentication & Authorisation
◦	User registration with email verification
◦	Login via username/password and optional OAuth (Google/GitHub)
◦	Role-based access control (RBAC)
◦	Password reset via secure token
•	FR-02 User Profile Management
◦	View and edit personal profile data
◦	Upload avatar/profile picture
◦	Manage notification preferences
•	FR-03 Core Business Module
◦	Create, Read, Update, Delete (CRUD) primary entities
◦	Search and filter with pagination
◦	Export data to CSV/PDF
•	FR-04 Notification System
◦	In-app notifications
◦	Email notifications for key events
•	FR-05 Reporting & Analytics (Admin)
◦	Dashboard with key metrics
◦	Exportable reports
•	FR-06 Audit Logging
◦	All state-changing actions logged with user, timestamp, and change delta

Key Workflows
Workflow 1 — User Onboarding: Guest visits site → Clicks Register → Fills form → Receives
                              email verification → Clicks link → Account activated → Redirected to dashboard.

Workflow 2 — Core CRUD:      User logs in → Navigates to module → Creates/Edits record →
                              System validates → Saves → Confirmation shown → Audit log written.

Workflow 3 — Admin Report:   Admin logs in → Opens Reports → Selects date range & filters →
                              System queries DB → Renders dashboard → Admin exports PDF.

2.2 Non-Functional Requirements
Category	Requirement	Target / Standard
Performance	API response time (p95)	< 300 ms under normal load
Performance	Page load time (LCP)	< 2.5 seconds (Core Web Vitals Good)
Scalability	Concurrent users	Support 500 concurrent users without degradation
Security	Authentication	HTTPS everywhere; JWT with short-lived tokens (15 min)
Security	Data at rest	AES-256 encryption for PII fields
Security	OWASP Top 10	All items addressed; verified by SAST scan
Reliability	Uptime SLA	99.5% monthly availability
Reliability	Backup frequency	Daily DB backups; 30-day retention
Accessibility	WCAG standard	WCAG 2.1 Level AA compliance
Usability	Mobile responsiveness	Fully responsive (320 px – 4K)
Maintainability	Code coverage	≥ 80% unit + integration tests
Compatibility	Browser support	Chrome, Firefox, Edge, Safari (last 2 major versions)

2.3 Assumptions & Constraints
Assumptions
•	Users have access to a modern web browser and stable internet connection
•	The hosting environment supports containerisation (Docker)
•	A relational database is sufficient for the initial data model
•	The team has basic proficiency with the chosen tech stack
•	Third-party OAuth providers (Google) remain available and their APIs stable
Constraints
•	Project must be delivered within the academic deadlines stated in the guidelines
•	All source code and artefacts must be hosted on GitHub
•	No commercial/paid infrastructure beyond a basic cloud tier (cost constraint)
•	Team size and skillset are fixed for the duration of the project




## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart       # Brand palette (noon yellow #FEF200, green #006C35)
│   │   ├── app_dimens.dart       # Spacing, radii, card sizes
│   │   └── app_strings.dart      # Bilingual EN/AR strings
│   ├── theme/
│   │   └── app_theme.dart        # MaterialApp ThemeData (Space Grotesk)
│   └── utils/
│       └── price_formatter.dart  # SAR / ر.س formatting with intl
│
├── data/
│   ├── models/
│   │   ├── product_model.dart    # ProductModel + ProductBadge enum
│   │   ├── cart_item_model.dart  # CartItemModel (product + qty)
│   │   ├── category_model.dart   # CategoryModel
│   │   └── banner_model.dart     # BannerModel (gradient, emoji, bilingual)
│   ├── data_sources/
│   │   └── local_data_source.dart  # Static mock data (swap → Firestore)
│   └── repositories/
│       ├── product_repository.dart  # getProducts / getCategories / getBanners / search
│       └── cart_repository.dart     # add / remove / update / clear
│
├── logic/
│   ├── cart/
│   │   ├── cart_cubit.dart       # addProduct, removeProduct, updateQuantity
│   │   └── cart_state.dart       # items, total, itemCount, freeShippingProgress
│   ├── product/
│   │   ├── product_cubit.dart    # loadAll, searchProducts, setBannerIndex, nextBanner
│   │   └── product_state.dart    # ProductStatus enum, products, banners, categories
│   └── locale_cubit.dart         # toggleLocale() → Locale('en') ↔ Locale('ar')
│
├── presentation/
│   ├── screens/
│   │   └── home_screen.dart      # Main screen composing all sections
│   └── widgets/
│       ├── noon_navbar.dart           # Floating navbar, scroll-aware pill morph
│       ├── hero_banner_carousel.dart  # Auto-sliding banners with dot indicators
│       ├── category_item.dart         # Animated circle category pill
│       ├── product_card.dart          # Hover lift, parallax emoji, Add to Cart
│       ├── cart_sidebar.dart          # Slide-in drawer, free shipping progress bar
│       ├── product_detail_modal.dart  # Full modal with qty selector
│       ├── countdown_timer.dart       # Live HH:MM:SS countdown
│       ├── star_rating.dart           # 5-star rating row
│       └── promo_strip.dart           # 3-column express / returns / secure row
│
└── main.dart   # MultiRepositoryProvider + MultiBlocProvider entry point
```

---

## Features Converted

| React Feature | Flutter Equivalent |
|---|---|
| `useMagnetic` hook | `MouseRegion` + `AnimatedScale` |
| `IntersectionObserver` stagger | `flutter_animate` `FadeEffect` + `SlideEffect` with `delay` |
| CSS `transform: translateY(-10px) scale(1.02)` on hover | `AnimatedContainer` with `Matrix4` transform |
| `setInterval` countdown | `dart:async` `Timer.periodic` |
| `useState` for cart | `CartCubit` + `BlocBuilder` |
| RTL toggle (`dir="rtl"`) | `Directionality` widget + `LocaleCubit` |
| Cart drawer with `translateX` | `AnimatedPositioned` + `Stack` |
| Banner auto-slide | `Timer` in `HeroBannerCarousel` → `ProductCubit.nextBanner()` |
| Free shipping progress bar | `LinearProgressIndicator` driven by `CartState` |
| Product modal (`slideUp` animation) | `showDialog` + `flutter_animate` |
| Price formatting (`SAR / ر.س`) | `PriceFormatter` util using `intl` |

---

## Setup

```bash
flutter pub get
flutter run
```

### Dependencies
- `flutter_bloc` — state management (Cubit)
- `equatable` — value equality for states/models
- `google_fonts` — Space Grotesk typeface
- `flutter_animate` — staggered entrance animations
- `intl` — number/price formatting
- `shimmer` — skeleton loading (ready to wire up)
- `go_router` — routing (ready to extend)

---

## Swapping Mock Data → Firebase / Firestore

In `ProductRepository`, replace the `LocalDataSource` calls with Firestore queries:

```dart
Future<List<ProductModel>> getProducts() async {
  final snap = await FirebaseFirestore.instance.collection('products').get();
  return snap.docs.map((d) => ProductModel.fromJson(d.data())).toList();
}
```

Add `fromJson` / `toJson` to each model and you're production-ready.
