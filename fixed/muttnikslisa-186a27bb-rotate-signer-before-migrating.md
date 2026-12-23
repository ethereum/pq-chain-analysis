---
id: muttnikslisa-186a27bb-rotate-signer-before-migrating
format: 2
title: 'MuttniksLisa: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed mints are off. If the owner turns one on, a signer with real code breaks public and whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  name: MuttniksLisa
  code: verified
  code_url: https://etherscan.io/address/0x186a27bb459eb4a1c6b85d97213afb2158b2d823#code
  copies: 1
  admin: '0x9b1593fd114b67376e5ebbbaf73f70abeae3e983'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  file: contracts/Muttniks.sol
  line: 145
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer)
  says: mutnikMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  file: contracts/Muttniks.sol
  line: 271
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x235aae9ed08edfe150fd71592d51b1af44c57034'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  file: 'contracts/Muttniks.sol'
  line: 141
  has: 'if (!publicMintOn) revert SaleNotStarted();'
  says: 'mutnikMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  fn: 'publicMintOn()(bool)'
  is: false
  says: 'At the block publicMintOn() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  file: 'contracts/Muttniks.sol'
  lines:
  - 259
  - 260
  has: 'function setPublicStatus(bool status) external onlyOwner {'
  says: 'The owner can turn one on with setPublicStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  fn: 'owner()(address)'
  is: '0x9b1593fd114b67376e5ebbbaf73f70abeae3e983'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: wl-state
  call: '0x186a27bb459eb4a1c6b85d97213afb2158b2d823'
  fn: 'whitelistMintOn()(bool)'
  is: false
  says: 'mutnikMintWhitelist, the other signed entry, needs whitelistMintOn, which is false too'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (!publicMintOn) revert SaleNotStarted();') that fails at the block ( fn: 'publicMintOn()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPublicStatus(bool status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "866240eea6c99fcb345e0b29f20ab5674795d142ae105ce55c3390d487438b99"
related: []
---

## What happens

MuttniksLisa checks the signer's ECDSA signature for public and whitelist mints, but both signed mints are off. The owner can turn one on; then a signer that takes real code breaks public and whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mutnikMint](https://etherscan.io/address/0x186a27bb459eb4a1c6b85d97213afb2158b2d823#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPublicStatus](https://etherscan.io/address/0x186a27bb459eb4a1c6b85d97213afb2158b2d823#code) change the signer and turn a signed mint on, which are off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x235a…7034](https://etherscan.io/address/0x235aae9ed08edfe150fd71592d51b1af44c57034), an account without code.

## Reviewer notes

### Mechanism

mutnikMint (contracts/Muttniks.sol, line 131) recovers a signer on line 145 and tests it on line 145 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Muttniks.sol, line 271) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicMintOn() is false, so mutnikMint, the signed entry, reverts at line 141. The owner, an account without code that has sent transactions, can turn one on with setPublicStatus (line 259); the path is not closed for good. mutnikMintWhitelist, the other signed entry, needs whitelistMintOn (line 165), which is false.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
