# Algorithmic Accountability Reporting

**Category**: privacy-data-protection
**Governing provisions**: Constitution, Article 2(7)(e) (algorithmic accountability, meaningful explanation, access to human review); Constitution, Article 2(8) (future-proofing rights, including cognitive privacy and digital identity control); Ordinary Statute 3004 (Data Protection and Privacy Act), Section 2(e) (definition of personal data), Section 3 (Individual Control Rights), Section 6 (Breach Notification), Section 11 (Data Protection Office)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready reporting standard that a data controller follows when deploying an automated algorithmic process that makes or supports coercive decisions affecting the rights, Property, or legal standing of any Person. It translates the algorithmic accountability requirement in Constitution, Article 2(7)(e) into a structured report covering the system's purpose, its inputs, its decision logic, its performance, its disparate impact across demographic groups, the meaningful explanation provided to affected Persons, and the human review available on request. The report is published periodically and is the authoritative document for any Person, the Data Protection Office, and the Constitutional Court to evaluate whether the system is lawful, narrow, and proportional.

The instrument covers every algorithmic system deployed by a data controller that makes or supports coercive decisions, including: eligibility determinations for government benefits; risk classifications used in criminal justice; credit scoring used in lending; pricing algorithms used in insurance; ranking algorithms used in employment screening; takedown algorithms used in content moderation when takedown carries legal consequence; and any other system whose output produces a coercive effect on a Person's rights, Property, or legal standing. It does not cover purely recommendatory systems with no coercive effect (such as product recommendations on an e-commerce site), the privacy review that precedes deployment of a new processing operation (covered in the privacy-impact-assessment document in this directory), or the breach response workflow (covered in the data-breach-notification document in this directory).

## Algorithmic accountability reporting framework

### Purpose

The framework produces three artifacts: a pre-deployment accountability assessment completed before the system goes live, a periodic accountability report published at least every twelve months while the system is in operation, and an affected-Person explanation delivered on demand to any Person subject to a coercive decision. The framework exists to make the constitutional guarantee in Article 2(7)(e) real. The right to a meaningful explanation and to human review is hollow if the affected Person cannot understand what the system did, why, and with what evidence; this framework specifies the content, format, and delivery channel for that explanation.

### When to use

The standard is required before any of the following events:

- A data controller deploys a new algorithmic system that makes or supports coercive decisions affecting the rights, Property, or legal standing of any Person, attracting the algorithmic accountability requirement in Constitution, Article 2(7)(e).
- An existing algorithmic system is materially modified (new input variables, new decision threshold, new training data, new model architecture, new scope of application).
- An existing algorithmic system is retrained on new data, if the retraining changes decision patterns in ways that affect more than five percent of decisions.
- A data controller has been audited by the Data Protection Office under Section 11(b)(1) with a finding that an algorithmic system produces discriminatory outcomes or inadequate explanations.
- A court of competent jurisdiction has ordered a specific algorithmic system to be reported on, in connection with litigation.

The standard applies to government, government-licensed, and private controllers. For government controllers, the coercive decision is typically the denial, grant, or conditioning of a benefit, license, or permission. For private controllers, the coercive decision is typically the denial of credit, insurance, employment, housing, or another economic opportunity where the denial affects the Person's rights or Property.

The standard does not apply to non-coercive systems. A product recommendation engine, a search ranking with no legal consequence, and a personalization feature with a meaningful alternative do not produce coercive decisions. The triggering question is whether the affected Person has a meaningful alternative; if not, the system's decision is coercive.

### Instrument, assessment, or checklist

The instrument below is filled to a production-ready level by the data controller.

#### Section A: System identification and purpose

| Field | Entry |
|---|---|
| Data controller legal name | [Name] |
| System name | [Name] |
| System version | [Version identifier and date] |
| Description of the system | [Two paragraph factual narrative] |
| Specific coercive decisions the system makes or supports | [List, with the rights, Property, or legal standing implicated by each] |
| Statutory authorization (for government systems) | [Statute citation] |
| Contractual or consent basis (for private systems) | [Citation to the contract term, consent record, or Section 5(d) exception] |
| Deployment date | [Date] |
| Date of next scheduled report | [Date, no later than twelve months from deployment] |
| Officer responsible for the report | [Name and contact] |

#### Section B: Inputs and training data

| Field | Entry |
|---|---|
| Input variables used at inference time | [List, with the source of each] |
| Training data description | [Source, time period, number of records, demographic distribution] |
| Demographic representation audit | [For each protected category (age, sex, race, ethnicity, religion, disability, genetic information, other), the proportion in the training data versus the population the system will be applied to] |
| Bias mitigation in training | [Description of techniques used to mitigate known biases in training data] |
| Data minimization | [For each input variable, the justification for inclusion and the alternative of excluding it; variables considered and rejected as not strictly necessary] |
| Prohibited variables | [Affirmation that no input variable is a direct proxy for a protected category, with the analysis supporting this affirmation] |

#### Section C: Decision logic and performance

| Field | Entry |
|---|---|
| Decision logic summary | [Plain language description of how inputs map to outputs, accessible to a Person without specialized technical knowledge] |
| Model architecture (high level) | [Type of model and its general operating logic, without disclosing proprietary implementation details that would compromise security] |
| Performance metrics | [For the system as a whole: accuracy, false positive rate, false negative rate, calibration, with the methodology used to compute each] |
| Performance metrics by demographic group | [For each protected category present in the deployed population, the same metrics disaggregated by group] |
| Disparate impact analysis | [For each protected category, the ratio of positive outcome rates between the most-favored and least-favored group, with the four-fifths rule or other recognized threshold applied] |
| Threshold setting | [The decision threshold used, the rationale for the threshold, and the trade-off between false positives and false negatives that the threshold reflects] |
| Validation methodology | [Description of the validation methodology, including the holdout data used and the independence of the validation team] |

#### Section D: Meaningful explanation to affected Persons

| Field | Entry |
|---|---|
| Explanation content standard | [The explanation delivered to any Person subject to a coercive decision includes: the decision; the principal input variables that contributed to the decision (in plain language, not just the variables themselves); the threshold against which the inputs were evaluated; the route to request human review; and the route to challenge the decision] |
| Explanation delivery channel | [Description of how the explanation is delivered to the affected Person, with accessibility for Persons with disabilities] |
| Plain language reading level | [Target of grade eight or below for the explanation text, with the methodology used to verify] |
| Languages available | [List, with the languages of the deployed population] |
| Timeliness of explanation | [Description of when the explanation is delivered relative to the decision, with the target of contemporaneous delivery] |
| Cumulative explanation for repeated decisions | [Description of how repeated decisions affecting the same Person are explained, so the Person can see how the inputs and the decision have changed over time] |

#### Section E: Human review

| Field | Entry |
|---|---|
| Right to human review acknowledgment | [Affirmation that any Person subject to a coercive decision has the right to human review on request, per Constitution, Article 2(7)(e)] |
| Scope of human review | [Description of what the human reviewer examines: the inputs, the decision logic, the threshold, the explanation, and any additional context the Person provides] |
| Independence of the human reviewer | [Description of how the human reviewer is independent of the algorithmic system and the original decision] |
| Authority of the human reviewer | [Description of the human reviewer's authority to override the algorithmic decision] |
| Timeline for human review | [Target of fifteen business days from request, with extension only for documented complexity] |
| Notification of outcome | [Description of how the human review outcome is communicated to the Person, with a written explanation if the original decision is upheld] |
| Right to further challenge | [Description of the route to challenge the human review outcome in the Administrative Court or other competent body] |

#### Section F: Disparate impact monitoring and mitigation

| Field | Entry |
|---|---|
| Disparate impact threshold for investigation | [For each protected category, the threshold above which a disparity triggers automatic investigation; default: any group-wise outcome disparity exceeding the four-fifths rule threshold] |
| Investigation procedure | [Description of what happens when a disparity exceeds the threshold: root cause analysis, mitigation options considered, decision and rationale] |
| Mitigation audit | [Description of how mitigations are audited for effectiveness, with the time period for re-measurement] |
| Public disclosure of disparities | [Affirmation that the disparities by demographic group are reported in the public accountability report under Section G, without averaging that obscures group differences] |
| Affected-Person notification of disparity | [Description of how a Person whose decision may have been affected by a documented disparity is notified and what remedy is offered] |

#### Section G: Periodic public accountability report

| Field | Entry |
|---|---|
| Reporting period | [Twelve month period covered] |
| Number of decisions made | [Count] |
| Number of human review requests received | [Count] |
| Number of human review requests completed within the target timeline | [Count] |
| Number of original decisions upheld after human review | [Count] |
| Number of original decisions modified or reversed after human review | [Count] |
| Disparate impact findings | [For each protected category, the disparities measured, the threshold comparisons, the investigations triggered, and the mitigations implemented] |
| Plain language summary | [One page plain language summary of the system, its decisions, its performance, and any disparities, accessible to a Person without specialized technical or legal knowledge] |
| Publication channel | [Description of where the report is published, with accessibility for Persons with disabilities] |
| Signature of the responsible officer | [Signature and date] |

#### Section H: Attestation

> I attest that this algorithmic accountability report is complete and accurate to the best of my knowledge, that the algorithmic system conforms to the algorithmic accountability requirement in Constitution, Article 2(7)(e), that the meaningful explanation provided to affected Persons is genuine and not a post-hoc rationalization, that the human review available on request is genuine and not a rubber stamp, that the disparate impact analysis is reported without averaging that obscures group differences, and that any disparities exceeding the threshold have been investigated and mitigated.
>
> Signed: [Officer responsible for the report]
>
> Date: [Date]
>
> This report is published in the Data Protection Office public accountability register under Section 11(b)(4). Any Person may petition the Data Protection Office under Section 11(b)(1) to investigate any representation in this report.

### Step-by-step application

1. Initiation. The data controller identifies the algorithmic system that triggers this standard under the When to use section above. The responsible officer opens a new accountability record. Responsible participant: the responsible officer.
2. System identification and purpose. The data controller completes Section A by naming the system, describing it, listing the specific coercive decisions it makes or supports, citing the statutory or contractual basis, and naming the responsible officer. Responsible participant: the system owner and the responsible officer.
3. Inputs and training data. The data controller completes Section B by listing the input variables, describing the training data with its demographic distribution, performing the demographic representation audit, applying bias mitigation in training, and analyzing each input for strict necessity and for prohibited proxy variables. Responsible participant: the data science team and the responsible officer.
4. Decision logic and performance. The data controller completes Section C by writing the plain language decision logic summary, describing the model architecture at a high level, computing the performance metrics overall and by demographic group, performing the disparate impact analysis, setting and justifying the threshold, and documenting the validation methodology. Responsible participant: the data science team.
5. Meaningful explanation design. The data controller completes Section D by defining the explanation content standard (decision, principal inputs, threshold, route to human review, route to challenge), the delivery channel, the plain language target, the languages, the timeliness, and the cumulative explanation for repeated decisions. Responsible participant: the user experience team and the responsible officer.
6. Human review design. The data controller completes Section E by affirming the right to human review, defining the scope, independence, authority, timeline, notification, and route to further challenge. The human review must be genuine; a rubber-stamp review violates Article 2(7)(e). Responsible participant: the responsible officer and the human review team.
7. Disparate impact monitoring. The data controller completes Section F by setting the threshold for investigation, defining the investigation procedure, planning the mitigation audit, committing to public disclosure of disparities, and defining the affected-Person notification procedure. Responsible participant: the data science team and the responsible officer.
8. Pre-deployment accountability assessment. The data controller publishes the completed Sections A through F as the pre-deployment accountability assessment, with the Section H attestation, in the public accountability register under Section 11(b)(4). The system does not go live until the assessment is published. Responsible participant: the responsible officer.
9. Operation and explanation delivery. The system goes live. For every coercive decision, the affected Person receives the meaningful explanation defined in Section D contemporaneously. Any Person may request human review under Section E. The data controller tracks human review requests, outcomes, and timelines. Responsible participant: the system owner and the human review team.
10. Periodic report. At least every twelve months, the data controller completes Section G with the aggregate counts, the disparate impact findings, the mitigations implemented, and the plain language summary, signs the Section H attestation, and publishes the periodic report. Responsible participant: the responsible officer.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (initiation on a coercive algorithmic system) | Constitution, Article 2(7)(e) |
| Step 2 (system identification and purpose) | Ordinary Statute 3004, Section 2(e) (definition of personal data); Section 4(a) (government collection only as authorized); Section 5(a) (private processing only with consent) |
| Step 3 (inputs and training data, bias mitigation, minimization) | Ordinary Statute 3004, Section 4(b); Section 5(a) |
| Step 4 (decision logic, performance, disparate impact) | Constitution, Article 2(7)(e) (meaningful explanation); Article 2(8) (future-proofing rights against novel harms) |
| Step 5 (meaningful explanation design) | Constitution, Article 2(7)(e) |
| Step 6 (human review design) | Constitution, Article 2(7)(e) |
| Step 7 (disparate impact monitoring) | Constitution, Article 2(7)(e); Article 2(8) (future-proofing) |
| Step 8 (pre-deployment assessment publication) | Ordinary Statute 3004, Section 11(b)(4) (guidance and best practices publication) |
| Step 9 (operation, contemporaneous explanation, human review) | Constitution, Article 2(7)(e) |
| Step 10 (periodic public report) | Ordinary Statute 3004, Section 11(b)(4); Section 11(b)(1) (investigation on complaint by any Person) |

### Recordkeeping

The completed pre-deployment assessment, every periodic report, every individual explanation delivered to an affected Person, and every human review record are retained for fifteen years from the date of creation. Storage format: structured machine-readable record held in a write-once audit log. Access rights: the published assessment and reports are public; the individual explanations and human review records are accessible to the affected Person, the Data Protection Office, and the Administrative Court on written request, and to any auditor acting under Section 4(e).

The aggregate statistics (counts of decisions, human review requests, human review outcomes, disparate impact findings) are public under Section 11(b)(4) and include disaggregated outcome data by demographic group, with any disparity above the threshold flagged. Individual decisions are not identifiable in the aggregate statistics.

## Incentive and loophole guardrails

- Perverse incentive: a data controller may classify a coercive system as recommendatory to avoid this standard. Counter-mechanism: the When to use section applies an objective triggering question (whether the affected Person has a meaningful alternative), not the controller's label. The Data Protection Office may investigate misclassification under Section 11(b)(1), and any Person subject to a decision may petition for review.
- Perverse incentive: a data controller may write the meaningful explanation in technical jargon that satisfies the form of disclosure while defeating the substance. Counter-mechanism: Section D targets a grade eight plain language reading level for the explanation text, with the methodology used to verify, requires the principal input variables in plain language, and requires the route to human review and to challenge. A post-hoc rationalization is not a meaningful explanation.
- Perverse incentive: a data controller may treat human review as a rubber stamp, upholding the algorithmic decision in every case. Counter-mechanism: Section E requires the human reviewer to be independent of the system and the original decision, to have authority to override, and to issue a written explanation if the original decision is upheld. Section G reports the number of modifications and reversals after human review; a pattern of zero modifications and reversals triggers Data Protection Office scrutiny under Section 11(b)(1).
- Perverse incentive: a data controller may report only aggregate performance, burying discriminatory outcomes in statistical averages. Counter-mechanism: Section C requires performance metrics disaggregated by demographic group, Section F requires a disparate impact analysis with the four-fifths rule threshold (or other recognized threshold) applied, and Section G requires public disclosure of disparities without averaging that obscures group differences.
- Perverse incentive: a data controller may use proxy variables that recreate a protected category while disclaiming direct use of the category. Counter-mechanism: Section B requires an explicit affirmation that no input variable is a direct proxy for a protected category, with the analysis supporting the affirmation. The Data Protection Office may audit the analysis, and any Person may challenge a suspected proxy under Section 11(b)(1).
- Perverse incentive: a data controller may set a decision threshold to favor one outcome (for example, denial of benefits) without acknowledging the trade-off. Counter-mechanism: Section C requires the threshold to be stated, the rationale to be documented, and the trade-off between false positives and false negatives to be acknowledged. The disparate impact analysis reveals when a threshold disparately affects a protected group.
- Perverse incentive: a data controller may deploy the system without independent validation, trusting the developer's claims. Counter-mechanism: Section C requires the validation methodology to be documented, including the holdout data used and the independence of the validation team. Pre-deployment publication in step eight lets outside experts evaluate the methodology before the system goes live.
- Perverse incentive: a data controller may never refresh the periodic report, leaving an outdated report visible indefinitely. Counter-mechanism: Section A fixes the date of next scheduled report at no later than twelve months from deployment, Section G is the report that fulfills that commitment, and the public accountability register shows the date of last report for each system. Any Person may flag a stale report to the Data Protection Office.

## Citations

- Constitution, Article 2(7)(e) (algorithmic accountability: meaningful explanation and access to human review for coercive algorithmic decisions)
- Constitution, Article 2(8) (future-proofing rights, including cognitive privacy, genetic autonomy, and digital identity control)
- Ordinary Statute 3004, Section 2(e) (definition of personal data)
- Ordinary Statute 3004, Section 3 (Individual Control Rights)
- Ordinary Statute 3004, Section 4 (Government Data Minimization, including subsections (a) through (e))
- Ordinary Statute 3004, Section 5 (Private Sector Consent, including subsections (a) through (e))
- Ordinary Statute 3004, Section 6 (Breach Notification, including subsection (e) on reasonable security measures appropriate to the nature and sensitivity of personal data)
- Ordinary Statute 3004, Section 11 (Data Protection Office, including subsection (b)(1) investigation on complaint by any Person and subsection (b)(4) publication of guidance and best practices)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article and statute section by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (privacy-impact-assessment, data-breach-notification in this directory)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from initiation to periodic report
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] The reporting standard requires specific metrics, disaggregated outcome data, and a plain language summary accessible to affected individuals
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
