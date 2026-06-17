# Aaradhana

Temple Abhishekam Booking, Prasadam Ordering, E-Ticket Generation, Video Delivery and Annual Reminder Platform.

## Tech Stack

### Mobile App

* Flutter (Android & iOS)

### Backend

* GoFiber

### Database

* PostgreSQL (NeonDB)

### Admin Portal

* Svelte

---

# Project Structure

## Frontend

```text
client/

├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
│
├── lib/
│
│   ├── core/
│   ├── shared/
│   └── features/
│
│       ├── auth/
│       ├── occasion/
│       ├── temple/
│       ├── catalogue/
│       ├── slot/
│       ├── profile/
│       ├── booking/
│       ├── payment/
│       ├── eticket/
│       ├── video_delivery/
│       ├── prasadam/
│       └── reminder/
```

## Backend

```text
server/

├── cmd/
├── config/
├── routes/
├── handlers/
├── services/
├── middleware/
├── models/
├── dto/
├── db/
├── utils/
└── docs/
```

---

# Development Rules

## Rule 1: Feature Ownership

Each feature has one owner.

Only the feature owner should modify:

### Example

Booking Owner

```text
client/lib/features/booking/
server/handlers/booking/
server/routes/booking.go
```

Prasadam Owner

```text
client/lib/features/prasadam/
server/handlers/prasadam/
server/routes/prasadam.go
```

---

## Rule 2: Do Not Create New Top-Level Folders

Allowed:

```text
features/booking/
features/payment/
```

Not Allowed:

```text
features/bookings/
features/payment_module/
features/new_payment/
```

Folder names must follow the approved project structure.

---

## Rule 3: Branch Naming

Each feature must have its own branch.

Examples:

```text
feature/auth
feature/temple
feature/catalogue
feature/booking
feature/payment
feature/prasadam
```

Never commit directly to main.

---

## Rule 4: Pull Before Starting Work

Before working:

```bash
git checkout main
git pull origin main

git checkout your-feature-branch
```

---

## Rule 5: Database Ownership

Only the Database Owner may edit:

```text
server/db/schema.sql
server/db/query.sql
```

If a feature requires database changes:

1. Raise a request
2. Discuss with Database Owner
3. Update schema
4. Regenerate SQLC files

---

## Rule 6: API Contracts

Before implementing a feature:

Document:

* Request body
* Response body
* Required fields
* Error responses

Frontend and backend must follow the same contract.

---

## Rule 7: Definition of Done

A feature is complete only when:

* Backend API completed
* Frontend UI completed
* API integrated
* No hardcoded data
* Tested successfully
* PR created

---

# Recommended Team Allocation

### Team A

* Occasion
* Temple
* Catalogue

### Team B

* Slot
* Profile
* Booking

### Team C

* Payment
* E-Ticket
* Prasadam

### Team D

* Video Delivery
* Reminder

### Platform Team

* Auth
* Core Services
* Integration
* Database

---

# Pull Request Checklist

Before creating a PR:

* [ ] Code compiles
* [ ] No console errors
* [ ] No hardcoded data
* [ ] API tested
* [ ] UI tested
* [ ] Feature follows project structure
* [ ] README rules followed

```
```
