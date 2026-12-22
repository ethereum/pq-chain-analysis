---
id: tamacorgi-30bd463d-rotate-signer-before-migrating
format: 2
title: 'Tamacorgi: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sales are locked. If the owner opens a signed phase, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  name: Tamacorgi
  code: verified
  code_url: https://etherscan.io/address/0x30bd463d2dd8217b0922efc8bccdd155b387c41a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0763d23eefe247db50ad2e9ac151b74d4f97fa2c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: Tamacorgi.sol
  line: 1554
  has: require(recoverSigner(signature) == adminSigner, "Not whitelisted");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: Tamacorgi.sol
  line: 1642
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dormant-condition
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: 'Tamacorgi.sol'
  line: 1549
  has: 'require(phase == SalePhase.Whitelist, "Whitelist sale is not active");'
  says: 'whitelistMint runs only in the Whitelist phase'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-condition-free
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: 'Tamacorgi.sol'
  line: 1573
  has: 'require(phase == SalePhase.FreeMint, "Claim is not active");'
  says: 'freeMint runs only in the FreeMint phase'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-recover-free
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: 'Tamacorgi.sol'
  line: 1574
  has: 'require(recoverSigner(signature) == adminSigner, "Not eligible");'
  says: 'freeMint checks the same stored signer'
  for:
  - what
  - evidence-1
- id: dormant-enum
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: 'Tamacorgi.sol'
  line: 1518
  has: 'Locked,'
  says: 'Phase 0 is Locked'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-phase
  call: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  fn: 'phase()(uint8)'
  is: '0'
  says: 'The phase is 0 (Locked) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  file: 'Tamacorgi.sol'
  line: 1617
  has: 'function setPhase(SalePhase phase_) external onlyOwner {'
  says: 'The owner can set the phase'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x30bd463d2dd8217b0922efc8bccdd155b387c41a'
  fn: 'owner()(address)'
  is: '0x0763d23eefe247db50ad2e9ac151b74d4f97fa2c'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x0763d23eefe247db50ad2e9ac151b74d4f97fa2c'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x0763d23eefe247db50ad2e9ac151b74d4f97fa2c'
  min: 1
  says: 'The owner has sent transactions by the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint (line 1554) checks ECDSA recovery against stored adminSigner with no 1271 path; setSigner (line 1642, onlyOwner) replaces it and owner 0x0763\u2026 is a live EOA."
  claims: "95d2a2e94f8300d7990e3d339ea6c5edfcbbdd822c754f49d466b453c084d6c6"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: phase Locked (0); owner setPhase reopens; recoverSigner == adminSigner, setSigner replaces; checks ok, signer slot read 0xd0e3\u20267431 has no code"
  claims: "6d35f1c84bc949c2cd196b4423f291dd1a8c65e55888c189f637d5f49497cf4d"
related: []
---

## What happens

Tamacorgi's signed mints, whitelistMint and freeMint, are dormant: the sale phase is Locked. The owner can set either phase; mints then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [whitelistMint and freeMint](https://etherscan.io/address/0x30bd463d2dd8217b0922efc8bccdd155b387c41a#code) run only in their sale phase, then check an ECDSA signature against the stored signer.
- [setPhase and setSigner](https://etherscan.io/address/0x30bd463d2dd8217b0922efc8bccdd155b387c41a#code) open a phase and replace the signer; only the owner can call them.
- The phase is Locked; the owner is [0x0763…fa2c](https://etherscan.io/address/0x0763d23eefe247db50ad2e9ac151b74d4f97fa2c), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (Tamacorgi.sol, line 1544) recovers a signer on line 1554 and tests it on line 1554 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Tamacorgi.sol, line 1642) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase is 0 (Locked, line 1518), so whitelistMint (line 1549) and freeMint (line 1573) fail. The owner, an account without code that has sent transactions, can set a phase with setPhase (line 1617); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Locked sale phase and the owner's setPhase that reopens it; migration notice and rating stand.
