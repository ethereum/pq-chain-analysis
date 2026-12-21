---
id: metagirlfriends-988f82a8-rotate-signer-before-migrating
format: 2
title: 'MetaGirlfriends: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  name: MetaGirlfriends
  code: verified
  code_url: https://etherscan.io/address/0x988f82a8520ad304568e2c0a4e4d558f6ed50bee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab22ad2edf9774c4aae550165397ebc6050a1f4e'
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
  source: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  file: contracts/metagf-FINAL.sol
  line: 1333
  has: 'require(signerAddress == ecrecover( _hashMaxCount( _msgSender(), maxCount, nonce) , v, r, s), "MG: invalid
    has'
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  file: contracts/metagf-FINAL.sol
  line: 1422
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  file: 'contracts/metagf-FINAL.sol'
  line: 1330
  has: 'require(mintingEnabled && whitelistEnabled, "MG: Presale minting disabled");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  fn: 'mintingEnabled()(bool)'
  is: false
  says: 'At the block mintingEnabled() is false, so the guard fails'
  for:
  - what
  - evidence-3
  - notes
- id: guard-setter
  source: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  file: 'contracts/metagf-FINAL.sol'
  lines:
  - 1426
  - 1427
  has: 'function toggleMinting() external devOrOwner{'
  says: 'The owner can turn it on with toggleMinting'
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x988f82a8520ad304568e2c0a4e4d558f6ed50bee'
  fn: 'owner()(address)'
  is: '0xab22ad2edf9774c4aae550165397ebc6050a1f4e'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: setSigner (contracts/metagf-FINAL.sol:1422) replaces the stored signer that presaleMint compares the recovery to at line 1333; no ERC-1271 path, and the owner is a live EOA."
  claims: "1546f4f2187f25b285e59ef8df1c9d2096472054fe928ddc3c4e4e2305b16761"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintingEnabled && whitelistEnabled, \"MG: Presale minting disabled\");') that fails at the block ( fn: 'mintingEnabled()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleMinting() external devOrOwner{'). Every claim is backed by a check that passed on the node."
  claims: "4bf47870755edeacfb6b8ee307bd8c78c14f7a812b7c78db1e2ca44170c0b143"
related: []
---

## What happens

MetaGirlfriends checks the signer's ECDSA signature for presale mints, but minting is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x988f82a8520ad304568e2c0a4e4d558f6ed50bee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x988f82a8520ad304568e2c0a4e4d558f6ed50bee#code) changes the signer.
- [toggleMinting](https://etherscan.io/address/0x988f82a8520ad304568e2c0a4e4d558f6ed50bee#code) can turn minting on, which is off; only the owner can call it.

## Reviewer notes

### Mechanism

presaleMint (contracts/metagf-FINAL.sol, line 1328) recovers a signer on line 1333 and tests it on line 1333 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/metagf-FINAL.sol, line 1422) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintingEnabled() is false, so presaleMint, the signed entry, reverts at line 1330. The owner, an account without code that has sent transactions, can turn it on with toggleMinting (line 1426); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
