---
id: soulmagic-dc7a73ab-rotate-signer-before-migrating
format: 2
title: 'SoulMagic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale phase is Locked. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  name: SoulMagic
  code: verified
  code_url: https://etherscan.io/address/0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb85bee2faa45037cf8eb4c5ebc5b3d743a388f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  file: SoulMagic.sol
  line: 1567
  has: require(recoverSigner(signature) == adminSigner, "Not whitelisted");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  file: SoulMagic.sol
  line: 1668
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x926ef80b270aa3b513bb632f3327d2f76ae06f93'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-condition
  source: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  file: SoulMagic.sol
  line: 1562
  has: 'require(phase == SalePhase.Whitelist, "Whitelist sale is not active");'
  says: whitelistMint needs the Whitelist phase before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-locked
  call: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  fn: phase()(uint8)
  is: '0'
  says: phase is 0 (Locked) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-setter
  source: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  file: SoulMagic.sol
  lines:
  - 1616
  - 1617
  has: 'function setPhase(SalePhase phase_) external onlyOwner { phase = phase_;'
  says: The owner can set the phase
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2'
  fn: owner()(address)
  is: '0xeb85bee2faa45037cf8eb4c5ebc5b3d743a388f4'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xeb85bee2faa45037cf8eb4c5ebc5b3d743a388f4'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xeb85bee2faa45037cf8eb4c5ebc5b3d743a388f4'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint needs Whitelist phase (Locked, SoulMagic.sol:1562) then adminSigner match (1567); owner codeless can setPhase and setSigner"
  claims: "97d25226e21c5fab57ec02a79912cdcec0d1b7f21b47401cdd5620089a0aae3f"
related: []
---

## What happens

SoulMagic's signed whitelistMint is dormant: the sale phase is Locked. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2#code) needs the Whitelist phase before its ECDSA signature against the stored signer is accepted.
- [setPhase](https://etherscan.io/address/0xdc7a73abbf19efdc9a5db0ff9d588501c8cf4da2#code) reopens the path; only the owner can call it. setSigner replaces the signer.
- The phase is Locked; the owner is [0xeb85…88f4](https://etherscan.io/address/0xeb85bee2faa45037cf8eb4c5ebc5b3d743a388f4), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (SoulMagic.sol, line 1557) recovers a signer on line 1567 and tests it on line 1567 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (SoulMagic.sol, line 1668) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase is Locked and whitelistMint (line 1562) needs Whitelist before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPhase (line 1616); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Locked sale phase and the owner's setPhase that reopens it; migration notice and rating stand.
