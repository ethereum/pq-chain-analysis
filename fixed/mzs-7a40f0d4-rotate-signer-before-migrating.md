---
id: mzs-7a40f0d4-rotate-signer-before-migrating
format: 2
title: 'MZS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is over. If the owner sets it back, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  name: MZS
  code: verified
  code_url: https://etherscan.io/address/0x7a40f0d4674bad90d8dd0c4d355e52347d861931#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b1e4a8cbb5509dc45ee7591d58dcf059ce8c828'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  file: contracts/MZS.sol
  line: 265
  has: require(signerAddress == recoverAddr(_msgSender(), "presaleMint", _signature), "Not authorized. You need
    to be
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  file: contracts/MZS.sol
  line: 126
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x622fe6e149d0bd12c88a1188213b27608e5825aa'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  file: 'contracts/MZS.sol'
  line: 262
  has: 'require(state == 1, "Presale is paused");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  fn: 'state()(uint256)'
  is: 2
  says: 'At the block state() is 2, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  file: 'contracts/MZS.sol'
  lines:
  - 161
  - 162
  has: 'function setState(uint256 val) external onlyOwner {'
  says: 'The owner can set it back with setState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7a40f0d4674bad90d8dd0c4d355e52347d861931'
  fn: 'owner()(address)'
  is: '0x5b1e4a8cbb5509dc45ee7591d58dcf059ce8c828'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(state == 1, \"Presale is paused\");') that fails at the block ( fn: 'state()(uint256)'  is: 2 ); the owner, an account without code, can reopen it ('function setState(uint256 val) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "cd5946be3c156ec1e5a6a6eca67b801aed4a75b71e48347822fec32cdf3771b6"
related: []
---

## What happens

MZS checks the signer's ECDSA signature for presale mints, but the presale is over. The owner can set it back; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x7a40f0d4674bad90d8dd0c4d355e52347d861931#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setState](https://etherscan.io/address/0x7a40f0d4674bad90d8dd0c4d355e52347d861931#code) change the signer and set the presale state, which is over; only the owner can call them.
- The address recovered in its latest signature check on record is [0x622f…25aa](https://etherscan.io/address/0x622fe6e149d0bd12c88a1188213b27608e5825aa), an account without code.

## Reviewer notes

### Mechanism

presaleMint (contracts/MZS.sol, line 261) recovers a signer on line 265 and tests it on line 265 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/MZS.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state() is 2, so presaleMint, the signed entry, reverts at line 262. The owner, an account without code that has sent transactions, can set it back with setState (line 161); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
