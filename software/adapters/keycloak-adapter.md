# Keycloak Adapter Specification

## 1. Purpose

This adapter integrates Keycloak as the central identity provider for all government systems. It handles four tasks. First, citizen login across all government services. Second, single sign-on so one login grants access to all systems. Third, role-based access control. Fourth, public key distribution for encrypted communications. Keycloak operates as an independent service, separate from the enterprise resource planning system, so that citizens can authenticate to other services even when the primary application is unavailable.

## 2. Legal Basis

- Article 2(7)(a) (digital signatures have legal force)
- Article 2(7)(c) (right to data portability)
- Article 2(8)(c) (control over digital identity)
- Article 2(6) (right to encryption)
- Article 6(25) (no centralized biometric database)
- Organic Statute 700, Section 17(a) (local-only biometric checks at polls)
- Article 4(8)(b) (Electoral Commission runs elections)
- Statute 3004 (data protection)

## 3. Role Mapping

### 3.1 Realm Structure

A single Keycloak realm serves all government services. The realm name matches the government domain. A separate master realm exists only for Keycloak administration and must not be exposed to external access.

### 3.2 Defined Roles

Four base roles map to the constitutional structure. Each role is a Keycloak realm role. Additional composite roles may combine base roles for specific duties.

| Role | Description | Constitutional Reference |
|------|-------------|------------------------|
| citizen | Any registered Person with a verified identity record in the Citizen Registry | Article 1(1)(d) (Citizen) |
| official | Any Person holding a government position with statutory authority | Article 2(14) (government employment) |
| administrator | A system administrator with technical access to government platforms | Derived from operational need |
| auditor | Audit Office, Fiscal Council, or oversight body member | Article 4(7) (Fiscal Council), Article 4(8) (Audit Office) |

### 3.3 Role Assignment Workflow

Role assignment follows a strict authorization chain.

1. The citizen role is assigned automatically when the Citizen Registry creates or activates a Voter Registration record.
2. The official role is assigned by a designated human resources administrator in the Frappe HR module. The assignment creates an event that the adapter consumes through the Keycloak Admin REST API.
3. The administrator role is assigned only by existing administrators through a dual-approval workflow. Both approvers must hold the administrator role. No self-approval is permitted.
4. The auditor role is assigned through a request from the Audit Office or Fiscal Council. The request must carry a digital signature from an authorized signatory within those bodies.

### 3.4 Role Hierarchy and Inheritance

No role inherits from another. Each Person holds exactly one base role at any time. A Person who is both a Citizen and an official holds the official role because it subsumes citizen access. When an official leaves government service, the adapter reassigns the citizen role within twenty-four hours.

### 3.5 Clearance Levels

For systems handling classified content under Annex 1, Section 9 (Restricted, Secret, Top Secret), the adapter maps clearance levels to Keycloak client-level attributes rather than roles. The attribute name is ``clearance_level`` and the allowed values are ``none``, ``restricted``, ``secret``, and ``top_secret``. Only officials with the appropriate clearance attribute may access content at each tier. The security officer for each department sets this attribute. Changes are audited.

## 4. Single Sign-On Architecture

### 4.1 Protocol

All government systems authenticate through Keycloak using OpenID Connect with Authorization Code Flow and Proof Key for Code Exchange. Direct access grants and implicit grants are disabled for all clients.

### 4.2 Client Registration

Each government system registers as a Keycloak client. The adapter maintains an inventory of all registered clients. The client configuration includes the following mandatory fields.

- Client ID matching the system service name
- Valid redirect URI matching the system public endpoint
- Client authentication enabled with a client secret stored in the deployment secrets manager
- Standard flow enabled
- Direct access grants disabled
- Service accounts enabled only for system-to-system integration
- Fine-grained OpenID Connect for per-scope access control

### 4.3 Token Lifecycle

Access tokens have a lifetime of five minutes. Refresh tokens have a lifetime of eight hours and a maximum reuse count of ten. After ten refreshes, the user must re-authenticate. Idle sessions expire after thirty minutes of inactivity. These values balance security with usability for citizens who access multiple government services in a single session.

### 4.4 Session Propagation

When a citizen logs into the enterprise resource planning portal, the same session credentials grant access to Decidim for referendums and CKAN for data downloads. The adapter achieves this by configuring all clients to use the same realm and by enabling token exchange between clients. Each client validates the token against the same Keycloak realm endpoint.

## 5. Biometric Template Storage Constraints

### 5.1 Constitutional Requirement

Constitution, Article 6(25) prohibits centralized databases for certain categories of data. Organic Statute 700, Section 17(a) applies this prohibition to biometric verification at polling stations. The rule is clear. Biometric checks must be local. They must use only the template on the physical credential. No central database may store or check biometric data for voting.

### 5.2 Adapter Compliance

Keycloak must not store biometric templates in any form. The adapter enforces this through the following constraints.

1. The Keycloak user profile must not include any biometric attribute fields. Custom user profile attributes for biometric data are prohibited.
2. If any code tries to write biometric data to a user profile, the adapter blocks it. It logs the attempt and alerts the administrator.
3. At polling stations, biometric checks run on the credential chip itself. The polling station device reads the chip and matches the template locally. It sends only a yes-or-no result to the voting system. Keycloak receives only the identity claim.
4. If a national identity credential includes a biometric component, the biometric template resides only on the physical credential. No government database accessible through Keycloak holds a copy.

### 5.3 Multi-Factor Authentication

The system supports time-based one-time passwords, hardware security keys, and SMS as a second factor. Device-based biometrics (fingerprint, face scan) may also serve as a second factor through WebAuthn. The biometric template stays on the device and never reaches Keycloak.

## 6. Public Key Distribution for End-to-End Encryption

### 6.1 Purpose

Each user publishes their encryption public key to their Keycloak profile. Other users retrieve it to encrypt messages through the Gameplan end-to-end encryption module. This supports four use cases. Attorney-client talks under Statute 2002, Section 9. Whistleblower reports under Statute 7001, Section 9(g). National Security talks under Annex 1. Cabinet-level policy talks.

### 6.2 Data Flow

1. A user generates an encryption key pair locally using the Olm and Megolm cryptographic library.
2. The user uploads only the public key to Keycloak through a custom user profile attribute named ``e2ee_public_key``.
3. The attribute value is the public key in Base64-encoded format.
4. Other users retrieve the public key through the Keycloak Account REST API or through a dedicated endpoint exposed by the adapter.
5. The adapter validates that the public key attribute contains a valid key before accepting the upload.

### 6.3 Key Rotation

Users may update their public key at any time. The adapter stores only the current key. Previous keys are not retained. Users are responsible for re-encrypting existing encrypted content with their new key before rotating. The adapter provides no key escrow, key recovery, or key backup functionality, consistent with Constitution, Article 2(6).

## 7. Data Flow

### 7.1 Authentication Flow

```
Citizen browser -> Government service (ERPNext, Decidim, CKAN)
  -> Redirect to Keycloak login endpoint
  -> Citizen enters credentials
  -> Keycloak validates against LDAP or local database
  -> Keycloak issues ID token and access token
  -> Redirect back to government service with authorization code
  -> Government service exchanges code for tokens at Keycloak token endpoint
  -> Government service validates token and creates local session
```

### 7.2 Identity Creation Flow

```
Citizen Registry module (ERPNext) creates new Citizen record
  -> ERPNext calls Keycloak Admin API to create user
  -> Adapter maps Citizen attributes to Keycloak user profile
  -> Keycloak assigns citizen role
  -> ERPNext receives Keycloak user ID and stores it in Citizen record
  -> User receives onboarding notification
```

### 7.3 Role Update Flow

```
Frappe HR module records employment change
  -> ERPNext publishes event to message queue
  -> Adapter consumes event
  -> Adapter calls Keycloak Admin API to update role
  -> Keycloak updates role assignment
  -> Adapter confirms update to ERPNext
  -> Audit log entry created in both systems
```

## 8. Synchronization

### 8.1 Real-Time Synchronization

The following operations use real-time synchronization through event-driven messaging.

- User creation: triggered by Citizen Registry module
- Role assignment and revocation: triggered by Frappe HR module
- Account deactivation on death or emigration: triggered by Citizen Registry module
- Public key update: triggered by user through their profile

The adapter consumes events from a message queue. The queue provides at-least-once delivery. The adapter implements idempotent operations so that duplicate events produce the same result.

### 8.2 Batch Synchronization

The following operations use batch synchronization on a daily schedule.

- Full reconciliation of citizen role assignments against the Citizen Registry voter roll
- Verification that all active officials in Frappe HR have the official role in Keycloak
- Audit of role assignments that lack a corresponding employment record
- Purge of orphaned accounts (Keycloak users with no matching Citizen record)

Batch reconciliation runs at two o'clock in the morning local time. It produces a reconciliation report. Any discrepancy triggers an alert to the system administrator and creates a ticket in the Frappe Helpdesk system.

### 8.3 Conflict Resolution

When a conflict exists between the Keycloak role and the source-of-truth system (Citizen Registry or Frappe HR), the source-of-truth system wins. The adapter overwrites the Keycloak role with the authoritative value. The previous Keycloak role is recorded in the audit log before the overwrite.

## 9. Error Handling

### 9.1 Keycloak Unavailability

If Keycloak is unavailable, all government services that depend on it for authentication shall display a maintenance page. No fallback to local authentication is permitted. Cached tokens continue to function until they expire. Once Keycloak is restored, all queued events are processed in order.

### 9.2 Failed Event Processing

If the adapter fails to process an event (network error, Keycloak API error, data validation error), the event remains in the queue. The adapter retries with exponential backoff starting at one minute, doubling up to a maximum of one hour. After five failed attempts, the event moves to a dead-letter queue. A dead-letter event triggers an alert and a Helpdesk ticket. Manual intervention is required to process dead-letter events.

### 9.3 Data Validation Errors

If the adapter receives an event with invalid data (missing required fields, invalid Citizen identifier, malformed public key), it rejects the event, logs the validation failure with full context, and moves the event to the dead-letter queue. No partial updates are applied.

### 9.4 Token Validation Failures

If a government service receives a token that Keycloak rejects as invalid, the service shall redirect the user to the Keycloak login page. The service must not attempt to validate the token locally. All token validation uses the Keycloak introspection endpoint. Services may also check the token signature against Keycloak public keys.

## 10. Authentication

### 10.1 External Authentication

The adapter authenticates to Keycloak Admin API using a service account with the administrator role. The credentials live in the secrets manager. The account has only the permissions it needs: create, read, update, and delete users, assign and revoke roles, and manage client settings.

### 10.2 Internal Authentication

Government services authenticate to Keycloak as OAuth 2.0 clients. Each client uses a unique client ID and client secret. Client secrets rotate every ninety days. The adapter automates secret rotation through the Keycloak Admin API and updates the secrets manager.

### 10.3 User Authentication Methods

Citizens authenticate using a username and password, with multi-factor authentication where the client requires it. Officials authenticating to systems handling classified content must use multi-factor authentication with a hardware security key. Password policy requires a minimum of twelve characters with no maximum length restriction. Password hashing uses Argon2id with current best-practice settings.

## 11. Audit Logging

The adapter logs all administrative operations performed through the Keycloak Admin API. Each log entry includes the timestamp, the acting user or service account, the target user, the operation performed, and the result. Audit logs are immutable and exported nightly to the CKAN open data platform in anonymized aggregate form (operation counts by type, no individual user data). The raw audit logs are retained for seven years and are accessible only to auditors holding the auditor role.