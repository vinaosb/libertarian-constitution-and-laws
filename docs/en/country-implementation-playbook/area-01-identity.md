# Area 1: Identity and Civil Registry Implementation Guide

## Overview

This area covers identity and civil registration. These systems form the base for voter rolls, tax files, and the optional national identity card. The card can carry a cryptographic voting token. The framework treats identity as a tool for voting, not as a universal pass. No person needs a government identity card to exercise any right.

## Legal Foundation

- Article 2(7)(a): digital signatures have the same legal effect as handwritten signatures.
- Article 2(7)(c): every person may get a copy of all personal data held by any government authority in a machine-readable format.
- Article 2(8)(c): every person controls their own digital identity. No authority may assign, withhold, revoke, or condition a digital identity credential except as the Constitution or a statute allows.
- Article 5(11)(i): the legislature may provide for civil registration of marriages, births, and deaths as an administrative record.
- Article 6(25): no centralized financial database and no centralized biometric database shall exist.
- Organic Statute 700, Section 3: voter registration is automatic at the age of majority using data from the civil register. Biometric checks for duplicate records are optional.
- Organic Statute 700, Section 6(f): a voter who completes in-person checks gets a national identity credential with an embedded voting token. The token is non-exportable, non-copyable, and non-transferable.
- Organic Statute 700, Section 17: the multi-channel voting system runs on the credential issued under Section 6(f).
- Organic Statute 711, Section 3: every citizen or lawful resident registers with the Population Registry. Section 3(j) bars all biometric data collection for this registration.
- Ordinary Statute 3004: data protection rules apply to all personal data in the Population Registry and the civil registry.

## Capacity Assessment Checklist

Before beginning, verify the following items. Each item maps to a specific rule.

- [ ] Civil registry coverage as a share of the eligible population. Measure against Annex 14 thresholds. The threshold is ninety percent for Tier 1, seventy percent for Tier 2, and below seventy percent for Tier 3.
- [ ] Whether biometric checks for duplicate voter records exist. Note that Organic Statute 711(3)(j) bars biometric collection for Population Registry registration. Note that Organic Statute 700(3)(f) permits biometric collection only for voter roll checks.
- [ ] Whether the country can issue national identity credentials with embedded voting tokens. The tokens must be non-exportable, non-copyable, and non-transferable. See Organic Statute 700(6)(f).
- [ ] An operational Audit Office that can audit the civil registry and the Electoral Commission. See Annex 14, Section 3(a) for Tier 1.
- [ ] Polling stations close enough to voters. The maximum is ten kilometers. See Organic Statute 700(5)(a).
- [ ] A reliable supply chain for indelible ink. See Organic Statute 700(5)(f).
- [ ] A data protection law in force. It must satisfy Ordinary Statute 3004.
- [ ] Civil service staff to run the Population Registry. No function may go to military, intelligence, or law enforcement bodies. See Organic Statute 711(3)(n).

## Tier 1: Full Multi-Channel Implementation

This tier applies to countries with an existing national identity system. The civil registry must cover at least ninety percent of eligible persons. The country must have biometric checks for duplicate records, an operational Audit Office, and the ability to issue cryptographic credentials. This area takes effect upon ratification.

### Immediate Actions (Day Zero to Day Ninety)

1. Audit the existing biometric civil registry against the limits in Article 6(25) and Organic Statute 700(3)(f). Confirm that biometric data serves only to find duplicate records. Confirm that no centralized biometric database is queried at polling stations. Confirm that any biometric template used at a polling station lives only on the individual credential and is checked locally.
2. Check whether the existing national identity credential meets the Organic Statute 700(6)(f) standard. The credential must carry a voting token that is non-exportable, non-copyable, and non-transferable. The token must bind to the individual device used for in-person checks. If the current credential falls short, the Electoral Commission shall publish a reissue schedule within thirty days.
3. Separate the Population Registry function from the voter roll function. The Population Registry (Organic Statute 711, Section 3) holds no biometric data. Any biometric data captured for voter checks under Organic Statute 700(3)(f) stays with the civil registry under strict access controls. It does not enter the active voter roll.
4. Set up the data link between the Population Registry and the Electoral Commission. This link supports automatic voter registration under Organic Statute 700(3)(c). It shall transfer only the data needed to confirm identity, age, and citizenship.
5. Confirm that civil registration under Article 5(11)(i) covers marriages, births, and deaths as administrative records. Confirm that no government definition of family structure exists and that no benefits or penalties attach to family composition.

### First Year Actions

1. Deploy the full multi-channel voting system under Organic Statute 700, Section 17. The primary channel is paper ballots cast in person. The supplementary channel is digital voting for citizens who have completed in-person checks. The fallback channel is provisional paper ballots. Test the disaster recovery procedures.
2. Complete in-person checks for the registered electorate. The ten-year credential cycle under Organic Statute 700(6)(f) starts on the date of each voter check. Track the share of the electorate that has completed checks and publish the figure each month.
3. Run the first annual security test of the digital voting system by an independent firm, as required by Organic Statute 700(6)(a)(5). Publish the test method and the security report within thirty days of each election under Organic Statute 700(6)(d).
4. Publish the source code for all electoral technology under Organic Statute 700(10)(e). Use a license that permits independent review.

### Operational Requirements

- The voting token on the national identity credential shall bind to the individual device used for in-person checks. It shall be non-exportable, non-copyable, and non-transferable.
- A voter who casts a digital vote may appear at any polling station and cast a paper ballot that overrides the digital vote. The Electoral Commission shall keep the two channels in sync to prevent double-counting.
- No centralized biometric database shall be queried at polling stations. Where used, biometric checks shall run locally against the template on the voter credential.
- Every person may get a copy of all personal data held by any government authority in a structured, machine-readable format.
- No authority may assign, withhold, revoke, or condition a digital identity credential except as the Constitution or a statute expressly allows. No person shall be required to use a government identity to access private services or to exercise any right.
- Indelible ink shall mark the finger of each in-person voter and shall remain visible for at least seventy-two hours.

### Common Pitfalls

- Merging the Population Registry and the voter roll into one database. The two serve different legal purposes. They follow different statutes. They carry different retention rules. Population Registry registration is not a prerequisite for voting under Organic Statute 711(3)(f).
- Keeping biometric data in the active voter roll. Organic Statute 700(3)(f) requires that biometric data stay solely with the civil registry. It shall be under strict access controls.
- Querying a central biometric database from polling stations. The law bars this practice. Any biometric check at a polling station shall run locally. It checks against the template on the voter credential.
- Collecting biometric data during Population Registry registration. Organic Statute 711(3)(j) bars this in all cases. Any existing biometric data collected in violation shall be deleted within ninety days.
- Conditioning access to private services or rights on a government identity credential. Article 2(8)(c) bars this. The credential authenticates voters. It is not a universal identity document.

## Tier 2: Paper Primary with Phased Digital Implementation

This tier applies to countries with a basic civil registry covering at least seventy percent of eligible persons. The country must have adequate polling stations and a reliable ink supply. The country lacks cryptographic credentials and biometric checks. This area follows a phased approach.

### Immediate Actions (Day Zero to Year One)

1. Stabilize the paper-based civil registry. Begin recording births, deaths, and marriages as administrative records under Article 5(11)(i). Assign each person a unique number under Organic Statute 711(3)(b). Collect only the fields listed in Organic Statute 711(3)(c). Collect no biometric data under Organic Statute 711(3)(j).
2. Set up the Population Registry as a civil-service function separate from the voter roll. Confirm that no function goes to military, intelligence, or law enforcement bodies under Organic Statute 711(3)(n).
3. Build the data link with the Electoral Commission to enable automatic voter registration under Organic Statute 700(3)(c). The link may run in batch mode on paper records during this period. The Electoral Commission shall verify each transfer against the voter roll.
4. Confirm that polling stations meet the ten-kilometer maximum in Organic Statute 700(5)(a). Document any gaps and publish a fix plan within ninety days.
5. Confirm that the indelible ink supply chain meets Organic Statute 700(5)(f) across the country. The ink shall remain visible for at least seventy-two hours.

### Phased Build-Out (Year One to Year Five, extendable to Year Ten)

1. Digitize the paper civil registry. Prioritize records for citizens nearing the age of majority. This ensures that automatic voter registration under Organic Statute 700(3)(c) runs on digital records before the next election. Digitization shall preserve the ban on biometric data in Organic Statute 711(3)(j).
2. Build biometric capacity for the voter roll only. The Electoral Commission may, but need not, capture biometric data for voter checks under Organic Statute 700(3)(f). Any biometric data captured under this power serves only to find duplicate records. It stays with the civil registry under strict access controls. It does not enter the active voter roll.
3. Build capacity to issue cryptographic credentials. The target credential shall meet the Organic Statute 700(6)(f) standard. The build-out shall include secure issuance sites, trained staff, and an audit trail for every credential issued.
4. Build independent certification capacity for the voting system. Annex 14, Section 4(d) requires independent certification by a recognized security firm before the supplementary digital channel may launch. The Electoral Commission shall publish the certification decision with a written explanation. The Constitutional Court may review the decision upon petition by any citizen.
5. Pilot in-person checks at a small number of Electoral Commission offices. Track the share of the electorate that has completed checks. Expand capacity as coverage grows.

### Transition Milestone to Tier 1

The country shall move to Tier 1 upon certification by the Electoral Commission that all of the following are met. Annex 14, Section 4(d) sets these rules.

- National identity credentials issued to at least ninety percent of the registered electorate. Each credential shall meet the Organic Statute 700(6)(f) standard.
- Biometric checks for duplicate records operational across the entire civil registry. The limits in Organic Statute 700(3)(f) on use and retention shall apply.
- Voting infrastructure independently certified by a recognized security firm.

The Electoral Commission shall publish the certification decision with a written explanation. The Constitutional Court may review the decision upon petition by any citizen. The supplementary digital channel shall not launch until all prerequisites of Organic Statute 700(6)(f) are met and certified.

## Tier 3: Paper Only with International Support Implementation

This tier applies to countries that lack a reliable civil registry. It also applies to countries that lack adequate polling stations or a reliable ink supply. A country that lacks any one of these three elements qualifies for Tier 3 under Annex 14, Section 5(a). This area requires international support.

### Immediate Actions (Day Zero to Year Three)

1. Conduct a baseline census of the eligible population under international observation. Record name, date of birth, citizenship status, and address. The census shall collect no biometric data, consistent with Organic Statute 711(3)(j).
2. Build a paper-based civil registry from the census data. Begin recording births, deaths, and marriages as administrative records under Article 5(11)(i). Train registry staff through international technical assistance programs under Annex 14, Section 5(e).
3. Hold the first elections on paper ballots under expanded international observation per Organic Statute 700(7)(i). The expanded observer presence runs for the first three election cycles after ratification.
4. Set up the Population Registry as a civil-service function. Confirm that no function goes to military, intelligence, or law enforcement bodies under Organic Statute 711(3)(n). Build the data link with the Electoral Commission for automatic voter registration. The link may run on paper records at first.
5. Build the polling station network to meet the ten-kilometer maximum in Organic Statute 700(5)(a). Document gaps. Prioritize fixes in areas with the lowest coverage.
6. Build a reliable indelible ink supply chain meeting Organic Statute 700(5)(f).

### Capacity Building (Year Three to Year Ten, extendable to Year Fifteen)

1. Digitize the civil registry. Prioritize records for citizens nearing the age of majority. Preserve the ban on biometric data in Organic Statute 711(3)(j) during digitization.
2. Build basic Audit Office capacity to conduct independent audits of the civil registry, the Population Registry, and the Electoral Commission. Annex 14, Section 5(c) lists this as a required outcome of the transition period.
3. Build the data protection framework required by Ordinary Statute 3004. All personal data in the Population Registry and the civil registry is subject to these standards. Build the capacity to enforce data subject rights, including the right to data portability under Article 2(7)(c) and the right to digital identity control under Article 2(8)(c).
4. Begin building biometric capacity for the voter roll, subject to the limits in Organic Statute 700(3)(f). This step is optional. Where built, it shall operate only after the data protection framework is in force.
5. Begin building capacity to issue cryptographic credentials, targeting the Organic Statute 700(6)(f) standard. This step prepares the country for Tier 2 transition. It does not authorize the supplementary digital channel until Tier 1 certification under Annex 14, Section 4(d).

### Transition Milestone to Tier 2

The country shall move to Tier 2 upon certification by the Electoral Commission, supported by international observation, that all of the following are met. Annex 14, Section 5(d) sets these rules.

- A reliable civil registry covering at least ninety percent of the eligible population. This threshold is higher than the seventy percent needed to enter Tier 2 from ratification. It reflects the expectation that a country moving up from Tier 3 builds a stronger registry than the minimum to remain at Tier 2.
- Indelible ink supply chain operational across the country, meeting Organic Statute 700(5)(f).
- Polling stations adequate for all registered voters within the ten-kilometer maximum in Organic Statute 700(5)(a).

The Electoral Commission shall publish the certification decision with a written explanation. The Constitutional Court may review the decision upon petition by any citizen.

### No Permanent Tier 3

No country may remain at Tier 3 indefinitely under Annex 14, Section 5(f). The binding transition plan shall include specific annual milestones. Each milestone shall state the capacity target for that year. Each milestone shall state the evidence required to show success. Failure to meet milestones for three straight years triggers a mandatory Electoral Commission assessment. The Commission shall issue a report to the National Council with recommendations for faster transition. The report shall be published. The Constitutional Court may, upon petition by any citizen, order specific fixes.

## Cross-References

- Migration Roadmap, Phase One: the interim Electoral Commission is established within thirty days of the effective date. The first national elections follow within one hundred twenty days under Article 12(14)(a)(3).
- Migration Roadmap, Phase One: first-priority statutes include Organic Statute 700 and Organic Statute 711, enacted within ninety days under Article 12(20)(a).
- Ratification Guide: ratification rules and referendum thresholds for the adopting country.
- Annex 14, Sections 3, 4, and 5: tier qualification rules, immediate provisions, phased provisions, transition milestones, and international support for this area.
- Annex 14, Section 5(f): no permanent Tier 3. Annual milestone monitoring. Constitutional Court action upon petition by any citizen.
- Annex 14, Section 6: incentive neutrality. No tier shall give any financial, political, or operational benefit for staying at that tier. Any financial incentive that rewards delay is void.
- Software catalog: civil registry systems, credential issuance systems, and voting infrastructure that support this area.
- Related areas: Area 2 (Tax and Revenue) uses the Population Registry number under Organic Statute 711(3)(b) for tax files. Area 5 (Courts and Arbitration) draws jurors from the voter roll under Organic Statute 701(6)(a). Area 8 (Military and Defense) relies on civil registry records of citizens for security service duties under Article 5(2).

## Typology Considerations

### Population Density

Sparse population raises the cost of meeting the ten-kilometer polling station maximum. It also raises the cost of in-person check facilities. Countries with sparse population should use mobile registration units and periodic visits to remote areas. Dense population simplifies polling station coverage. It also increases the load on biometric systems, because more records must be checked against each new entry.

### Economic Base

A diversified economy with a financial sector often has identity infrastructure that can be adapted for credential issuance. A resource-focused economy may lack this base. It may need to build from scratch. Capacity-building partnerships under Annex 14, Section 4(e) or Section 5(e) shall run on voluntary agreement. They shall not use new taxes, as required by Annex 14, Section 6(5).

### Legal Tradition

A civil law tradition often already separates civil registration from criminal records. This maps well onto the framework's split between the Population Registry and the voter roll. A common law tradition may lack a unified civil registry. The adopting country may need to consolidate existing records into a single Population Registry. In both traditions, the Organic Statute 711(3)(j) ban on biometric data and the Organic Statute 711(3)(n) ban on delegation to security bodies shall apply from day one.

### Infrastructure Baseline

The starting infrastructure maps directly to the tier system. A country with an operational identity system, biometric checks, ninety percent coverage, an operational Audit Office, and credential issuance capacity qualifies for Tier 1. See Annex 14, Section 3(a). A country with seventy percent coverage, adequate polling stations, and a reliable ink supply, but lacking credentials and biometric checks, qualifies for Tier 2. See Annex 14, Section 4(a). A country lacking any one of a reliable civil registry, adequate polling stations, or a reliable ink supply qualifies for Tier 3. See Annex 14, Section 5(a). The Electoral Commission shall assign the highest tier for which the country meets all criteria. Assignment of a lower tier than the country qualifies for is void under Annex 14, Section 1(5).
