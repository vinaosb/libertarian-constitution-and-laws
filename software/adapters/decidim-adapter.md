# Decidim Adapter Specification

## 1. Purpose

This adapter connects Decidim for all statutory referendums, citizen initiatives, participatory budgeting, and public assemblies. Decidim authenticates through Keycloak. It gets voter data from the Citizen Registry. No other tool in the stack provides these features.

## 2. Legal Basis

- Constitution, Article 4(9) (referendums as a legislative function)
- Article 4(8)(b) (Electoral Commission runs elections)
- Article 2(7)(d) (online voting must be secure and auditable)
- Organic Statute 700, Section 8 (referendum trigger by citizen petition)
- Organic Statute 700, Section 9 (referendum conduct rules)
- Organic Statute 700, Section 9(d) (balanced information document)
- Organic Statute 700, Section 17 (voting channels)
- Organic Statute 700, Section 7 (risk-limiting audit)

## 3. Referendum Trigger Workflow

### 3.1 Signature Collection Phase

The trigger workflow begins when a citizen initiative publishes its proposed measure on the Decidim platform. The adapter then enables the following process.

1. Decidim displays the proposed measure text and provides a digital signature collection form.
2. Citizens authenticate through Keycloak to sign the initiative. Each signature is validated against the voter register in real time.
3. The adapter checks the Citizen Registry to confirm the signer is a registered voter.
4. The adapter stores a hash of each signature linked to the voter record. It keeps the hash and timestamp, not the signature.
5. Signature collection period must not exceed one hundred eighty days per Organic Statute 700, Section 8(b). The adapter enforces this by disabling the signature form at the deadline.
6. The adapter publishes a real-time signature count on the Decidim initiative page. The count updates within five minutes of each new verified signature.

### 3.2 Signature Verification Phase

Upon submission of collected signatures, the adapter triggers the verification process.

1. The adapter packages all signature hashes and transmits them to the Electoral Commission system.
2. The Electoral Commission verifies each signature against the voter register within thirty days per Organic Statute 700, Section 8(c).
3. The adapter gives the Commission a batch check tool. It can check single signatures or request a full report.
4. The adapter flags any duplicate signatures, signatures from ineligible voters, or signatures that fail cryptographic validation.
5. Results appear on the Decidim page showing totals submitted, verified, and rejected with reasons.

### 3.3 Referendum Scheduling

If verified signatures equal at least five percent of the registered electorate per Organic Statute 700, Section 8(a), the adapter proceeds to scheduling.

1. The Electoral Commission sets a referendum date no fewer than ninety days and no more than one hundred eighty days after verification.
2. The adapter creates a referendum event in Decidim with the confirmed date.
3. The adapter publishes the full text of the proposed measure at least sixty days before the referendum date per Organic Statute 700, Section 8(e).
4. The referendum page goes public with the measure text in read-only form.

## 4. Balanced Information Document

### 4.1 Constitutional Requirement

Organic Statute 700, Section 9(d) requires the Electoral Commission to publish a balanced information document for each referendum. The document shall present arguments for and against the proposed measure and shall be compiled from submissions by qualified parties.

### 4.2 Adapter Data Flow

1. The adapter creates a submission portal in Decidim where qualified parties may upload argument documents.
2. Qualified parties are defined by statute and include the initiative sponsors, registered political parties, and any organization that collected signatures for or against the measure.
3. Each submission includes the party name, a statement of support or opposition, and the argument text.
4. The adapter checks that each submission meets the format rules set by regulation.
5. The Commission reviews submissions and compiles the document. The adapter provides a drafting tool.
6. The compiled document is published on the Decidim referendum page at least thirty days before the referendum date.
7. The document is also published through CKAN in machine-readable format per Constitution, Article 2(7)(b).

### 4.3 Balance Enforcement

The adapter enforces structural balance through the following rules.

- The document must contain at least one argument for and at least one argument against.
- Arguments for and against must receive equal placement and equal formatting.
- The Electoral Commission may not add its own arguments or editorial commentary.
- Submissions that are defamatory, misleading, or off-topic go back to the submitter for a fix. The adapter tracks the fix cycle and enforces the deadline.

## 5. Vote Counting Integration

### 5.1 Multi-Channel Architecture

The adapter supports three voting channels as defined in Organic Statute 700, Section 17.

- Primary channel: paper ballots cast in person at polling stations
- Supplementary channel: digital voting through the pre-validated system
- Fallback channel: provisional paper ballots at any polling station

### 5.2 Digital Vote Capture

For the supplementary digital channel, the adapter handles the following.

1. A voter who pre-validated in person gets a voting token. The token cannot be copied, exported, or transferred. It is bound to the device used for pre-validation.
2. On the referendum date, the voter authenticates through Keycloak to the Decidim voting interface.
3. The adapter verifies the voter eligibility and the presence of a valid voting token.
4. The voter selects their vote. The adapter encrypts the vote with a coercion-resistant method.
5. The encrypted vote is stored in the ballot box. No plaintext vote is stored at any point.
6. The adapter records that the voter cast a vote but not how they voted. This enables the revote rule in Organic Statute 700, Section 17(c).

### 5.3 Revote Handling

Per Organic Statute 700, Section 17(c), a voter who cast a digital vote may appear in person and cast a paper ballot. The in-person paper ballot invalidates the prior digital vote.

1. When a voter casts a paper ballot, the polling station system sends a revocation event to the adapter.
2. The adapter marks the digital vote as revoked in the ballot box.
3. A real-time sync system stops double-counting. It flags any second digital vote after an in-person revote.
4. The adapter logs the revocation with the time, station, and ballot ID but not the vote choice.

### 5.4 Vote Tallying

1. At poll closure, the adapter initiates the tally for all three channels.
2. Paper ballots are counted at the polling station under observation. Counts are transmitted to the central tally system through a signed and encrypted channel.
3. Digital votes are decrypted in a secure tally event. No single party holds the full decryption key.
4. The adapter merges the three channel tallies into a single result set. Revoked digital votes are excluded.
5. The adapter produces a preliminary result within six hours of poll closure.

### 5.5 Risk-Limiting Audit Integration

Per Organic Statute 700, Section 7, the adapter supports risk-limiting audits.

1. The adapter exports a random sample of paper ballots for manual comparison with the digital count.
2. The sample size is calculated to achieve the statistical confidence level prescribed by regulation.
3. If the sample reveals a discrepancy exceeding the threshold, the adapter triggers a full hand recount.
4. Audit results are published on the Decidim referendum page and through CKAN.

## 6. Data Flow

### 6.1 Voter Eligibility Check

```
Citizen authenticates through Keycloak to Decidim
  Decidim calls adapter eligibility endpoint
  Adapter queries Citizen Registry API
  Citizen Registry returns voter status and district
  Adapter returns eligibility decision to Decidim
  Decidim grants or denies access to voting interface
```

### 6.2 Digital Vote Submission

```
Voter selects option on Decidim voting page
  Decidim sends encrypted ballot to adapter
  Adapter verifies voter eligibility and voting token
  Adapter checks for prior revocation
  Adapter stores encrypted ballot in ballot box
  Adapter records vote cast (not vote content) against voter record
  Adapter returns confirmation to Decidim
  Decidim displays confirmation to voter
```

### 6.3 Tally and Results Publication

```
Poll closes then adapter locks ballot box
  Paper counts arrive from polling stations
  Adapter reconciles digital and paper counts
  Adapter excludes revoked digital votes
  Adapter runs threshold decryption on digital votes
  Adapter merges channel tallies
  Adapter publishes preliminary results on Decidim
  Audit sample extracted and compared
  Final results certified by Electoral Commission
  Final results published on Decidim and CKAN
```

## 7. Synchronization

### 7.1 Real-Time Synchronization

- Voter eligibility checks: each check queries the Citizen Registry in real time
- Vote cast records: written to the ballot box immediately upon submission
- Revocation events: processed immediately when received from polling stations
- Signature verification: queries the Electoral Commission system in real time during the verification phase

### 7.2 Batch Synchronization

- Nightly reconciliation of voter eligibility data against the Citizen Registry to detect any status changes since the last check
- Pre-referendum batch verification of all eligible voters in the affected districts, run forty-eight hours before the referendum date
- Post-referendum batch export of anonymized turnout statistics by district for publication through CKAN

### 7.3 Data Isolation

Data flows one way only. Voter data moves from the Citizen Registry to Decidim. No data moves from Decidim back. Vote records in Decidim are never visible to any other government system.

## 8. Error Handling

### 8.1 Decidim Unavailability During Voting

If Decidim is down during voting, the digital channel is down too. Voters use paper ballots instead. The adapter does not extend the voting period for technical failures unless the Electoral Commission triggers disaster recovery under Organic Statute 700, Section 17(e).

### 8.2 Citizen Registry Query Failure

If the adapter cannot reach the Citizen Registry to verify voter eligibility, the digital voting interface displays an error and instructs the voter to use a paper ballot. The adapter logs the failure and alerts the system administrator. The error does not prevent any voter from casting a paper ballot.

### 8.3 Duplicate Vote Detection

If a voter tries to cast a second digital vote, the adapter rejects it. The adapter logs the attempt and tells the voter they already voted. The voter may still cast a paper ballot under the revote provision.

### 8.4 Cryptographic Operation Failures

If a vote encryption, token validation, or tally decryption operation fails, the adapter logs the failure with full diagnostic context and alerts the system administrator. The affected vote is quarantined for manual review. No vote is silently discarded.

## 9. Authentication

### 9.1 User Authentication

All Decidim users authenticate through Keycloak using OpenID Connect. The adapter configures Decidim as an OAuth 2.0 client in the Keycloak government realm. Decidim delegates all authentication to Keycloak and does not maintain its own user store.

### 9.2 System Authentication

The adapter logs into the Citizen Registry and Electoral Commission using service accounts from the secrets manager. Each system has its own account with the fewest permissions needed.

### 9.3 Administrative Access

Decidim administrative functions (referendum creation, result publication, initiative management) are restricted to users holding the official role in Keycloak. Electoral Commission staff require both the official role and a specific ``electoral_commission`` client-level role assigned by the Electoral Commission administrator.

## 10. Anti-Coercion Measures

Per Organic Statute 700, Section 17(f), the adapter implements the following.

- No voting channel issues a receipt to the voter. The digital voting system displays a confirmation that the vote was recorded but provides no proof of how the voter voted.
- The digital system uses a coercion-resistant method. A voter cannot prove to anyone else how they voted.
- Photography of marked ballots is prohibited at all polling stations. The adapter does not provide any interface that could facilitate photographic proof of a digital vote.
- The revote rule lets a coerced voter override a digital vote with a paper ballot. A coercer cannot check the final vote.