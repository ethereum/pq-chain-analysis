---
id: bytecoderepository-1ce2b1be-rotate-signer-before-migrating
format: 2
title: Gearbox auditors must give a new key before moving their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an approved auditor moves its key's account to real code; the owner can approve a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  name: BytecodeRepository
  project: gearbox
  label: 'Gearbox: Bytecode Repository'
  code: verified
  code_url: https://etherscan.io/address/0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a#code
  copies: 2
  family: ce8154430d257cb425f57c454b0105dc
  upgradeable: 'no'
  admin: '0xb1576bba248d48cbdf50000db84a0df8cde7b3ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 126
impact: liveness
action: Add each auditor's new key with addAuditor before that auditor moves its signing account to real code.
evidence_level: source
checks:
- id: audit-recover
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  lines:
  - 324
  - 325
  has: address auditor = ECDSA.recover(_hashTypedDataV4(reportHash), auditReport.signature);
  says: an audit report's signature is recovered with ECDSA and must match the named auditor
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 321
  has: if (!_auditorsSet.contains(auditReport.auditor)) revert AuditorIsNotApprovedException(auditReport.auditor);
  says: the auditor must be in the approved set
  for:
  - action
  - evidence-1
  - what
- id: audited-gate
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 360
  has: if (!isBytecodeAudited(bytecodeHash)) revert BytecodeIsNotAuditedException(bytecodeHash);
  says: bytecode is allowed for deployment only with a report from an approved auditor
  for:
  - what
- id: rotate-add
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 500
  has: function addAuditor(address auditor, string memory name) external override onlyOwner nonZeroAddress(auditor)
    {
  says: the owner can approve a new auditor key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate-remove
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 508
  has: function removeAuditor(address auditor) external override onlyOwner {
  says: the owner can remove an auditor key
  for:
  - evidence-1
  - what
- id: owner
  call: '0x77777777144339bdc3accee992d8d4d31734cb2e'
  fn: crossChainGovernanceProxy()(address)
  is: '0xb1576bba248d48cbdf50000db84a0df8cde7b3ca'
  says: the repository's owner is the governance proxy of Gearbox's instance manager, a live contract
  for:
  - justification
  - what
- id: auditors
  call: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  fn: getAuditors()(address[])
  is:
  - '0xf8b42e1fbcfae22a37c4e3956cd532a4e57516f9'
  - '0x9a4ff94ec9400698cd7fbe28b1dc0d347a05310d'
  - '0xc9e0d8dcebf7323437dc952b92d6fdfcd4e3da57'
  - '0x192bdd30d272aabc2b1c3c719c518f0f2d10cc60'
  - '0x749e8dcf9c5bec1cd69ad8d04ae8146dd5eab647'
  says: five auditor keys are approved at the block
  for:
  - evidence-2
  - what
- id: watchpug
  code: '0x192bdd30d272aabc2b1c3c719c518f0f2d10cc60'
  is: delegation
  says: the WatchPug auditor key holds an EIP-7702 delegation, which still recovers
  for:
  - evidence-2
- id: a1
  code: '0xf8b42e1fbcfae22a37c4e3956cd532a4e57516f9'
  is: empty
  says: this auditor key has no code
  for:
  - evidence-2
- id: a2
  code: '0x9a4ff94ec9400698cd7fbe28b1dc0d347a05310d'
  is: empty
  says: this auditor key has no code
  for:
  - evidence-2
- id: a3
  code: '0xc9e0d8dcebf7323437dc952b92d6fdfcd4e3da57'
  is: empty
  says: this auditor key has no code
  for:
  - evidence-2
- id: a5
  code: '0x749e8dcf9c5bec1cd69ad8d04ae8146dd5eab647'
  is: empty
  says: this auditor key has no code
  for:
  - evidence-2
- id: team
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 2
  has: // Gearbox Protocol. Generalized leverage for DeFi protocols
  says: the verified source names Gearbox Protocol
  for:
  - project
- id: no-pause
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  lines:
  - 319
  - 320
  has: function submitAuditReport(bytes32 bytecodeHash, AuditReport calldata auditReport) external override {
  says: submitAuditReport has no pause or access modifier; its only state guards are an uploaded bytecode and an
    approved auditor
  for:
  - what
- id: live-tx
  tx: '0x6e40639fff0735b508b5a851161be0c62138a9cd22a1b58f42f408dd718bf783'
  to: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  ok: true
  says: an audit report submitted at block 26,384,516 succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ce2b1be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title/justification: bytecode authors also sign with ECDSA (uploadBytecode, lines 243-245),
    and the most active signer 0x287e619f… is an author, not an auditor; the card must name authors too; action:
    addAuditor does not help authors; a migrating author must upload from a new key, and for a public contract type
    that key is refused (line 389) unless the owner wipes the type with removePublicContractType (the card was edited
    after this answer)'
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with one sentence added by its author for the rule change of #1193: submitAuditReport is live
    at the block, with no pause, five approved auditors, and a report accepted at block 26,384,516; the notes name
    addAuditor and removeAuditor (owner only) as the setters. PQ-17, INFORMATIONAL, as before, about auditors only.
    The refuter''s objection that authors also sign stays answered by the address''s separate PQ-21 card.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitAuditReport needs an approved auditor whose ECDSA signature recovers (BytecodeRepository.sol:321-325), allow paths need it (360,377); owner addAuditor rotates (500); 5 auditors live"
  claims: "6100b86ca5ff9d1abd7a311e259f762518d80a85782e68a33e89abc326ecb7fb"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitAuditReport recovers with ECDSA and requires an approved auditor; addAuditor and removeAuditor are owner-only; five auditors approved, one on a 7702 delegation that still recovers; live at the block"
  claims: "6100b86ca5ff9d1abd7a311e259f762518d80a85782e68a33e89abc326ecb7fb"
related: []
---

## What happens

Gearbox's bytecode repository deploys a contract version only after an approved auditor's ECDSA-signed report is submitted. An auditor whose account takes real code cannot sign; an EIP-7702 delegation keeps working. The owner can add and remove auditor keys. It is live: five auditors are approved.

## Evidence

- [submitAuditReport](https://etherscan.io/address/0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a#code) recovers the auditor with ECDSA and requires it to be approved; addAuditor and removeAuditor are owner-only.
- Five auditor keys are approved [here](https://etherscan.io/address/0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a#readContract); one holds an EIP-7702 delegation, none has real code.

## Reviewer notes

### Mechanism

submitAuditReport (lines 319-336) requires the report's auditor to be in the approved set (line 321), recovers the EIP-712 report hash with OpenZeppelin ECDSA.recover and requires the result to equal that auditor (lines 324-325); anyone may send the report. isBytecodeAudited (292-299) needs one report by a currently approved auditor, and allowSystemContract and allowPublicContract (360, 377) refuse bytecode without one; deploy (179-180) needs an allowed hash. Under EIP-8151 an auditor account with real code recovers nothing and ECDSA.recover reverts, so that auditor cannot add reports; the other approved auditors still can. addAuditor and removeAuditor (500, 508) are onlyOwner; owner is an immutable, at the block 0xb157...b3ca, the contract the Gearbox InstanceManager 0x7777...cb2e names as its crossChainGovernanceProxy and whose bytecodeRepository() is this address. State at the block: live. Guards on the path: the bytecode must be uploaded (line 320, set by uploadBytecode, open to any author), the auditor must be approved (five are, getAuditors; setters addAuditor and removeAuditor, owner only), the signature must match, and no identical signature may already be stored; there is no pause. A report succeeded at block 26,384,516. Existing reports stay valid while their auditor stays approved: isBytecodeAudited does not re-check signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an auditor with code: submitAuditReport has none (lines 321-325).
- Ruled out: a direct path: no function records an audit report without the auditor's signature; the owner can only manage the auditor set.
- Ruled out: a signature already relied on and re-checked later: reports are checked once when submitted and are not re-verified by isBytecodeAudited (lines 292-299), so this is not a rated finding.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through the ecrecover builtin, which forwards all gas; the scan found no constant gas.
- Ruled out: uploadBytecode (lines 243-245) also recovers the author, who must be the caller on mainnet; that is a separate notice for authors (entry by own signature), not folded into this card.
- Ruled out: key state: getAuditors at the block lists five keys; four have no code and WatchPug's holds an EIP-7702 delegation, which still recovers.
- Ruled out: the other copy of this code is not read here; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
