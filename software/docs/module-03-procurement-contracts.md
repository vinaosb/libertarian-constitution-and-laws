# Module Design Document: Procurement and Contracts

## Catalog Reference

- **Catalog entry**: software/README.md, Layer 3 custom ERPNext modules (Procurement and Contracts)
- **Legal mandates**: Constitution, Article 4(8) (civil service, competitive processes); Organic Statute 716 (Public Integrity and Anti-Corruption Act, Sections 12-14); Annex 6 (governance and elections, transparency provisions); Constitution, Article 2(16) (open by default)
- **Build priority phase**: Phase One (Day Zero to Day Ninety) per software catalog

## Overview

The Procurement and Contracts module manages all government purchasing from tender initiation through contract performance and closeout. It enforces transparent competitive tendering as the default procurement method, tracks beneficial ownership of suppliers to detect conflicts of interest, and publishes procurement data in machine-readable format as required by the constitution's open-by-default principle. The module serves three primary user roles: procurement officers who create and manage tenders, suppliers who bid on contracts, and Audit Office staff who monitor compliance.

## Architecture

- **Platform layer**: Runs on the shared k0s cluster with PostgreSQL database. No special infrastructure requirements beyond the standard Frappe stack.
- **Framework layer**: Extends the ERPNext Buying and Stock Entry modules with custom DocTypes for government-specific tendering, beneficial ownership disclosure, and public transparency reporting. Uses the Frappe Workflow engine for multi-step approval chains.
- **Integration layer**: Connects to the Business Entity Registry module for supplier identity verification, the Beneficial Ownership Registry module for conflict-of-interest detection, the Tax and Revenue module for payment processing, and the Audit Office dashboard via Frappe Insights for compliance monitoring.

Data flows from tender creation through supplier bidding, evaluation, contract award, performance tracking, and final closeout. Each stage generates audit log entries automatically. The public-facing transparency portal pulls published procurement data via the Frappe REST API, cached and served through the government website built with Frappe Builder.

## Data Model

### Government Tender

- **Purpose**: Represents a public procurement opportunity
- **Key fields**:
  - `tender_title` (Data, required): Human-readable title
  - `tender_number` (Data, required): Unique identifier, auto-generated
  - `procurement_method` (Select): Competitive Tender, Sole Source (requires justification), Emergency
  - `estimated_value` (Currency, required): Total contract value estimate
  - `submission_deadline` (Datetime, required): Bid submission cutoff
  - `evaluation_criteria` (Table): Weighted criteria with points
  - `status` (Select): Draft, Published, Bidding, Evaluation, Awarded, Cancelled
- **Permissions**: Procurement officers create and edit; suppliers read published tenders; public reads published tenders
- **Workflow states**: Draft to Published (officer submits), Published to Bidding (deadline passes), Bidding to Evaluation (bids received), Evaluation to Awarded (evaluation complete), any state to Cancelled (with justification)

### Supplier Profile

- **Purpose**: Government supplier registration with beneficial ownership disclosure
- **Key fields**:
  - `supplier_name` (Data, required): Legal entity name
  - `business_entity_id` (Link to Business Entity): Cross-reference to registry
  - `beneficial_owners` (Table): Persons owning more than twenty-five percent, with identity verification
  - `conflict_of_interest_flag` (Boolean): Auto-set when beneficial owner matches government official registry
  - `certifications` (Table): Professional and quality certifications
- **Permissions**: Suppliers self-register and update; procurement officers read; Audit Office reads all
- **Legal basis**: Organic Statute 716, Section 13 (Blind Trust or Divestment Option) requires disclosure of portfolio-relevant asset holdings; Organic Statute 716, Section 12 (Post-Government Employment Registry) cross-checks for revolving-door violations

### Contract Record

- **Purpose**: Active government contract with performance monitoring
- **Key fields**:
  - `contract_number` (Data, required): Unique identifier
  - `tender_reference` (Link to Government Tender): Source tender
  - `supplier` (Link to Supplier Profile): Awarded supplier
  - `contract_value` (Currency, required): Total awarded value
  - `start_date`, `end_date` (Date, required): Performance period
  - `performance_milestones` (Table): Deliverables with dates and acceptance criteria
  - `amendments` (Table): Contract modifications with justification
  - `status` (Select): Active, Suspended, Completed, Terminated
- **Permissions**: Procurement officers create and edit; supplier reads own contracts; Audit Office reads all; public reads summary data

### Beneficial Ownership Disclosure

- **Purpose**: Per-supplier disclosure of ownership structure for transparency
- **Key fields**:
  - `supplier` (Link to Supplier Profile): Parent supplier
  - `owner_name` (Data, required): Beneficial owner legal name
  - `ownership_percentage` (Float, required): Percentage of ownership
  - `government_position` (Data): Current or former government position held, if any
  - `disclosure_date` (Date, required): When disclosure was filed
- **Legal basis**: Constitution, Article 4(8) (anti-cronyism); Organic Statute 716, Section 14 (Asset Ownership Restrictions for Regulators)

## Workflows

### Competitive Tendering

1. **Trigger**: Procurement officer creates a Government Tender in Draft status
2. **Steps**:
   - Officer completes tender details and evaluation criteria
   - Officer submits for publication (Draft to Published)
   - System publishes to public portal and notifies registered suppliers
   - Suppliers submit bids before deadline
   - System closes bidding at deadline (Published to Bidding to Evaluation)
   - Evaluation committee scores bids against weighted criteria
   - Contract awarded to highest-scoring bidder (Evaluation to Awarded)
   - Contract Record created automatically
3. **Legal basis**: Annex 6 transparency provisions; Constitution, Article 2(16) (open by default)
4. **Edge cases**: No bids received (re-tender or sole-source justification); tie in scoring (resolved by lot per Annex 6 election rules analogy); deadline extension (all registered suppliers notified)

### Sole-Source Justification

1. **Trigger**: Procurement officer selects Sole Source method
2. **Steps**:
   - Officer must complete a Justification section documenting why competitive tendering is not feasible
   - Justification requires approval from department head and Audit Office
   - Approved sole-source contract is published with justification on transparency portal
3. **Legal basis**: Anti-cronyism law of general application (Article 6(16)); Organic Statute 716 anti-corruption provisions
4. **Edge cases**: Audit Office rejects justification (revert to competitive tender); emergency procurement (expedited approval, retroactive Audit Office review within thirty days)

### Beneficial Ownership Conflict Detection

1. **Trigger**: Supplier registers or updates beneficial ownership information
2. **Steps**:
   - System cross-references beneficial owners against Post-Government Employment Registry (Organic Statute 716, Section 12)
   - If a match is found, system sets conflict_of_interest_flag to true
   - Flagged supplier is excluded from bidding until conflict is resolved
   - Audit Office receives automatic notification of flagged suppliers
3. **Legal basis**: Organic Statute 716, Sections 12-14 (revolving-door, post-government employment, asset restrictions)
4. **Edge cases**: Former official beyond five-year disclosure period (no flag); official in unrelated portfolio (no conflict); false negative (supplier omits beneficial owner; detected through Audit Office audit)

## Integration Points

- **Business Entity Registry**: Supplier identity verification at registration; updates propagate to supplier profiles
- **Beneficial Ownership Registry**: Real-time query during supplier registration and bid submission; batch synchronization nightly for ownership changes
- **Tax and Revenue**: Payment processing for contract invoices; tax withholding on supplier payments
- **Audit Office Dashboard (Frappe Insights)**: Real-time data feed for compliance monitoring; exception reporting for sole-source and flagged suppliers
- **Public Transparency Portal (Frappe Builder + CKAN)**: Machine-readable publication of tender notices, contract awards, and supplier data per Article 2(7)(b) and Article 2(16)
- **Keycloak**: Authentication and role mapping (procurement_officer, supplier, auditor, public_read)

## Security Considerations

- **Data classification**: Tender notices and contract awards are Public by default. Supplier financial details and evaluation committee deliberations are internal. Beneficial ownership disclosures are Public per anti-corruption provisions. Sealed bid contents are sealed until bidding closes.
- **Access control**: Procurement officers have create and edit on tenders within their department. Suppliers have create on bids for published tenders only. Audit Office has read on all records. Public has read on published tenders, awarded contracts, and supplier summary data.
- **Audit requirements**: Every state transition in tender, bid, evaluation, and contract workflows is logged with timestamp, user, and reason. Logs are immutable and retained for ten years per Audit Office requirements. Logs are exportable in machine-readable format for judicial proceedings.

## Deployment Notes

- **Database**: Standard PostgreSQL schema. No special extensions required. The Beneficial Ownership Disclosure table benefits from an index on `government_position` for fast conflict detection queries.
- **Configuration**: Key configuration values include the sole-source approval threshold (default: twice the median annual national income per Annex 6), the competitive tendering publication lead time (default: thirty days), and the beneficial ownership disclosure percentage threshold (twenty-five percent per the Business Entity Registry statute).
- **Performance**: The public transparency portal queries can be heavy when returning all contracts for a fiscal year. Implement pagination and caching via Frappe Insights dashboards. Bulk export via CKAN for large datasets.

## Edge Cases

1. **Supplier withdraws bid after submission but before deadline**: System allows withdrawal with timestamp logging. Bid contents remain sealed.
2. **Evaluation committee member has conflict with a bidder**: Member must recuse; recusal logged; alternate committee member appointed.
3. **Contract performance failure**: Procurement officer initiates termination workflow with cause documentation. Supplier may appeal to Administrative Court. Performance bond, if required, is forfeited per contract terms.
4. **Emergency procurement**: Officer bypasses competitive tendering with documented emergency justification. Audit Office reviews within thirty days. If Audit Office rejects emergency justification, contract is voided and re-tendered.
5. **Amendment exceeding original contract value by more than twenty percent**: Requires new competitive tender per anti-cronyism provisions. Amendment is blocked by workflow until tender is completed or sole-source justification is approved.

## Legal Mandate Traceability

| Feature | Legal Provision | Description |
|---|---|---|
| Competitive tendering as default | Constitution, Article 4(8) | Civil service operates on merit and competitive principles; procurement follows same standard |
| Public publication of tenders and awards | Constitution, Article 2(16) | Open-by-default principle; government data is public unless specifically exempted |
| Machine-readable publication | Constitution, Article 2(7)(b) | All government data published in machine-readable format |
| Beneficial ownership disclosure | Organic Statute 716, Sections 12-14 | Post-government employment registry, blind trust requirements, regulator asset restrictions |
| Anti-cronyism enforcement | Constitution, Article 6(16) | Law of general application prohibits subsidies, bailouts, and regulatory favoritism |
| Sole-source justification | Constitution, Article 4(8) | Non-competitive procurement requires documented justification and approval |
| Audit trail for all transactions | Constitution, Article 4(4)(b) | Fiscal Council and Audit Office oversight of all government financial operations |
| Revolving-door detection | Constitution, Article 4(5)(c)(2) | Ten-year cooling-off for former officials contracting with government |
| Supplier debarment for fraud | Ordinary Statute 2004 | Criminal fraud provisions apply to procurement fraud |
