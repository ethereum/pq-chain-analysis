---
id: fate-2a527111-rotate-signer-before-migrating
format: 2
title: 'Fate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  name: Fate
  code: verified
  code_url: https://etherscan.io/address/0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a265bcbb14f59cde9491592763ce5d09918f3ad'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: contracts/Fate.sol
  line: 79
  has: return _SIGNER_ADDRESS == hash.recover(signature);
  says: matchSignerAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: contracts/Fate.sol
  line: 99
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: 'Fate.sol'
  line: 51
  has: 'require(!publicLive, "Public live");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  fn: 'publicLive()(bool)'
  is: true
  says: 'publicLive at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: 'Fate.sol'
  lines: [95, 96]
  has: 'function setPublicStatus(bool status) external onlyOwner { publicLive = status;'
  says: 'the owner can turn it off with setPublicStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  fn: 'owner()(address)'
  is: '0x5a265bcbb14f59cde9491592763ce5d09918f3ad'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-condition-2
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: 'Fate.sol'
  line: 52
  has: 'require(presaleLive, "Presale not live");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag-2
  call: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter-2
  source: '0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49'
  file: 'Fate.sol'
  lines: [91, 92]
  has: 'function setPresaleStatus(bool status) external onlyOwner { presaleLive = status;'
  says: 'the owner can turn the presale on with setPresaleStatus'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Fate.sol:79 compares the stored _SIGNER_ADDRESS with an ECDSA recovery, with no 1271 selector in the code; the owner (live EOA) can replace it with setSignerAddress (line 99)."
  claims: "b4093f0a7ee8b5a8931d66bf745f8bee7e248f73236368322ef868a64f0d8538"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (publicLive() read; Fate.sol:51); the owner can reopen it with setPublicStatus (line 95); recovery against the signer, no 1271 selector."
  claims: "86d5afda88f45fbb3c6cfb8412fadec365146c7da64d8ebfa15fc108348cfb74"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut by both flags (publicLive() true, presaleLive() false, read on the node) and calls matchSignerAddress (Fate.sol:54); setSignerAddress replaces the signer, so the notice stands."
  claims: "410260ee8fc15d223eeebb89d282d2fe4767340bb83c3b6428a4a1a936ea7c0c"
related: []
---

## What happens

Fate's presaleMint checks the stored signer's ECDSA signature and is shut at the block by two flags: publicLive is on and presaleLive is off. The owner can turn one off and the other on; a signer with real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchSignerAddress](https://etherscan.io/address/0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49#code) changes the signer; only the owner can call it.
- At the block publicLive is on and presaleLive is off; the owner can reopen it with [setPublicStatus](https://etherscan.io/address/0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49#code) and [setPresaleStatus](https://etherscan.io/address/0x2a527111cec7db2fe59c99d0d743cc1a8f33ae49#code).

## Reviewer notes

### Mechanism

matchSignerAddress (contracts/Fate.sol, line 78) recovers a signer on line 79 and tests it on line 79 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Fate.sol, line 99) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicLive() is true and presaleLive() is false at the block, so presaleMint reverts (lines 51 and 52). The owner, an account without code that has sent transactions, can reopen it with setPublicStatus (line 95) and setPresaleStatus (line 91); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording adds presaleLive, the second flag presaleMint needs; migration notice and rating stand.
