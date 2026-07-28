# CKAN Adapter Specification

## 1. Purpose

This adapter connects CKAN to publish all government datasets. Article 2(7)(b) requires this open data publication. It receives data exports from the enterprise resource planning system on a schedule. Datasets include court rulings, procurement contracts, ownership records, campaign gifts, environmental data, facility audits, and audit logs.

## 2. Legal Basis

- Constitution, Article 2(7)(b) (machine-readable government data: laws, budgets, contracts, regulations, court judgments)
- Article 2(16)(e) (proactive publication of budgets and audit reports)
- Organic Statute 7001 (access to government information)
- Statute 7001 (beneficial ownership registry)
- Statute 7001, Section 9(g) (whistleblower protection)
- Statute 7002 (campaign finance and lobby registry)
- Statute 7003 (procurement and contracts)
- Article 4(7) (Fiscal Council budget oversight)
- Article 4(8) (Audit Office)

## 3. Machine-Readable Publication

### 3.1 Constitutional Requirement

Article 2(7)(b) requires all laws, budgets, contracts, regulations, and court judgments to be machine-readable. The data must work with open tools, not proprietary software. The legislature sets the technical standards by statute.

### 3.2 Adapter Data Flow

1. The enterprise resource planning system identifies records that are legally required to be publicly available.
2. The adapter polls the enterprise resource planning system on a schedule (see Section 6).
3. The adapter retrieves records that have been created, updated, or published since the last successful export.
4. The adapter converts the records to the right format for each CKAN dataset.
5. The adapter pushes the transformed data to CKAN through the CKAN application programming interface.
6. CKAN stores the data as a dataset resource. It updates the metadata with the new date, record count, and file size.

### 3.3 Format Requirements

The adapter publishes data in the following formats for each dataset.

- Primary format: Comma-separated values with a UTF-8 encoding and a machine-readable schema description in JSON Schema format.
- Secondary format: JavaScript Object Notation with the same schema.
- Each dataset includes a data dictionary that describes each field, its type, and any controlled vocabulary.
- Date fields use ISO 8601 format.
- Monetary amounts use four decimal places to avoid rounding errors.
- All files are compressed using gzip for download.

### 3.4 Interoperability

All published data uses open standards. No dataset needs proprietary software. Schema descriptions follow the Frictionless Data specification. Geographic data includes coordinate reference system metadata. Temporal data includes timezone information.

## 4. Public Registries

### 4.1 Campaign Contributions Registry

Per Statute 7002, the adapter publishes campaign gifts as a CKAN dataset.

**Dataset fields:** contributor name, contribution amount, contribution date, recipient candidate or committee, contribution type (monetary, in-kind), contributor occupation, contributor employer.

**Update frequency:** real-time. Each contribution recorded in the enterprise resource planning system is exported to CKAN within fifteen minutes.

**Access control:** fully public. No authentication required to download.

### 4.2 Procurement Contracts Registry

Per Statute 7003 and Article 2(16)(e), the adapter publishes procurement contracts as a CKAN dataset.

**Dataset fields:** contract number, contracting authority, supplier name, contract value, contract start date, contract end date, procurement method (open tender, restricted, direct), description of goods or services, award date, any modification records.

**Update frequency:** real-time for new awards, daily batch for modifications and status changes.

**Access control:** fully public.

### 4.3 Beneficial Ownership Registry

Per Statute 7001 and Constitution, Article 6(25), the adapter publishes beneficial ownership records as a CKAN dataset. Article 6(25) bars mandatory public ownership registries. The published registry contains only voluntarily disclosed information and information required by international agreements, subject to the conditions in Article 6(25).

**Dataset fields:** legal entity name, registration number, beneficial owner name, ownership percentage, date of acquisition, verification status.

**Update frequency:** daily batch synchronization with the Business Entity Registry module.

**Access control:** fully public for the published subset. The full non-public registry authorized under Article 6(25) is not published through CKAN and remains accessible only to the Financial Intelligence Unit under judicial warrant.

## 5. Audit Log Publication

### 5.1 Constitutional Requirement

Article 2(16) requires open government and proactive audit publication. The enterprise system logs every record change in an immutable audit trail.

### 5.2 What Is Published

The adapter publishes these audit items to CKAN.

- **Anonymized operation counts:** number of create, read, update, and delete operations per module per day. No individual user data.
- **System availability metrics:** uptime percentage and response time per government service per day.
- **Data quality metrics:** number of records requiring correction, correction turnaround time, by module per month.
- **Audit Office reports:** published in full as PDF and as structured machine-readable summaries.
- **Fiscal Council reports:** published in full as PDF and as structured machine-readable summaries.

### 5.3 What Is Not Published

These audit items are never published to CKAN.

- User access logs that show who viewed which record.
- Security event details that could reveal system vulnerabilities.
- Whistleblower report metadata that could identify the reporter.
- Classified content access logs under Annex 1, Section 9.

### 5.4 Update Frequency

Operation counts and uptime stats are published daily. Audit and Fiscal Council reports are published within a day of release.

## 6. Synchronization

### 6.1 Real-Time Synchronization

The following datasets use real-time (near-real-time) synchronization.

- Campaign contributions: exported within fifteen minutes of recording.
- New procurement awards: exported within thirty minutes of contract signing.
- Court judgments: exported within one hour of publication.
- Referendum results: exported immediately upon certification by the Electoral Commission.

Real-time exports use a message queue. When a record is created or updated in the enterprise resource planning system, the system publishes an event. The adapter consumes the event, transforms the data, and pushes it to CKAN.

### 6.2 Batch Synchronization

The following datasets use batch synchronization on scheduled intervals.

- Beneficial ownership records: daily at three o-clock in the morning.
- Budget data: weekly on Mondays at two o-clock in the morning.
- Environmental monitoring data: daily at four o-clock in the morning.
- Facility audit results: weekly on Fridays at two o-clock in the morning.
- Anonymized audit log aggregates: daily at one o-clock in the morning.
- Full dataset reconciliation: monthly on the first day of the month at midnight.

### 6.3 Reconciliation

The adapter performs a monthly full reconciliation. It compares the record count and checksum of each CKAN dataset against the source data in the enterprise resource planning system. Any discrepancy triggers an alert and a reconciliation report. The adapter automatically republishes any dataset that is out of sync.

## 7. Data Flow

### 7.1 Real-Time Export

```
ERPNext module creates or updates a public record
  -> ERPNext publishes event to message queue
  -> Adapter consumes event
  -> Adapter transforms record to target format
  -> Adapter pushes to CKAN via CKAN API
  -> CKAN updates dataset resource
  -> Adapter confirms success to ERPNext
```

### 7.2 Batch Export

```
Scheduled job triggers at configured time
  -> Adapter calls ERPNext REST API for changed records
  -> ERPNext returns record set
  -> Adapter transforms records to target format
  -> Adapter generates data dictionary if schema changed
  -> Adapter pushes to CKAN via CKAN API
  -> CKAN replaces or appends dataset resource
  -> Adapter logs export summary (record count, file size, duration)
```

### 7.3 Public Access

```
Citizen or application requests dataset from CKAN
  -> CKAN serves dataset metadata and resource files
  -> No authentication required for public datasets
  -> CKAN logs access for usage analytics
  -> Usage analytics published monthly as a CKAN dataset
```

## 8. Error Handling

### 8.1 CKAN Unavailability

If CKAN is unavailable when the adapter attempts to push data, the adapter queues the export and retries with exponential backoff starting at one minute, doubling up to a maximum of thirty minutes. If CKAN remains unavailable after one hour, the adapter escalates to the system administrator. Real-time exports that cannot be delivered within fifteen minutes are queued for delivery when CKAN is restored. Data is never lost.

### 8.2 Enterprise Resource Planning System Unavailability

If the enterprise resource planning system is unavailable during a scheduled batch export, the adapter skips the export and logs the failure. The next scheduled export picks up all records changed since the last successful export. The adapter uses a watermark timestamp to track the last successfully exported record for each dataset.

### 8.3 Data Transformation Errors

If the adapter encounters a record that cannot be transformed (missing required fields, invalid data types, values outside permitted ranges), it logs the error with the record identifier, skips the record, and includes the skipped records in the export summary. The export summary is reviewed daily by the data steward.

### 8.4 Schema Mismatch

If the adapter detects that the source data schema has changed (new fields, removed fields, changed data types), it halts the export for that dataset, alerts the data steward, and waits for manual schema mapping. No data is published with an outdated or incorrect schema.

## 9. Authentication

### 9.1 Adapter to CKAN

The adapter authenticates to CKAN using an application programming interface key stored in the deployment secrets manager. The key has write access to all government datasets. The key rotates every ninety days.

### 9.2 Adapter to Enterprise Resource Planning System

The adapter authenticates to the enterprise resource planning representational state transfer application programming interface using a service account token issued by Keycloak. The service account has read access to all public records across all modules.

### 9.3 Public Access

No authentication is required to access public datasets on CKAN. All datasets published by this adapter are fully public unless a specific statute requires restricted access. Restricted datasets (if any) use CKAN private dataset features with access granted through Keycloak.

## 10. Dataset Inventory

The adapter keeps a machine-readable list of all datasets. The list names each dataset, its source, its legal mandate, its update frequency, its last export time, and its record count. This list is itself a CKAN dataset. The Fiscal Council uses it in Frappe Insights dashboards per Article 4(7).