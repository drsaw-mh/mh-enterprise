# MindCare Hospital Management prototype

A mental health hospital operations prototype adapted from Dental_New. It retains the reference application's Flutter interface and Node.js API, including its patient, appointment, staff, billing, pharmacy, care plan, and follow-up workflows. The care focus selector replaces the dental chart. The included records are fictional examples.

## Run locally

Requirements: Flutter and Node.js 18 or newer.

```sh
cd backend
npm start
```

In a second terminal:

```sh
flutter run -d chrome --dart-define=API_BASE_URL=http://127.0.0.1:4000
```

To build the web client, run `flutter build web --dart-define=API_BASE_URL=http://127.0.0.1:4000`. Run the backend tests with `cd backend && npm test`.

## Prototype limitations

This is a starting point, not a production clinical system. The inherited API does not provide authenticated access control, and most changes are held in memory and lost on restart. Some legacy dental terminology and data structures remain. Do not enter real patient information. Secure authentication and authorization, durable storage, audit logging, clinical workflows and a privacy/security review are required before clinical use.
