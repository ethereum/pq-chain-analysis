---
id: mechahound-45deaee3-rotate-signer-before-migrating
format: 2
title: 'MechaHound: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting is closed. If the owner reopens it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  name: MechaHound
  code: verified
  code_url: https://etherscan.io/address/0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x191da0baf82f46e62d8c88f42f989e6aab2345f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Replace the signer with _setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  file: contracts/MechaHound.sol
  line: 99
  has: address signer = messagehash.toEthSignedMessageHash().recover(_signature);
  says: isMessageValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  file: contracts/MechaHound.sol
  line: 101
  has: if (ownerAddress == signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  file: contracts/MechaHound.sol
  line: 171
  has: function _setSigner
  says: _setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xeb07ee24e020f588084563c03e8ddcca0fd589aa'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  file: 'contracts/MechaHound.sol'
  line: 56
  has: 'require(MintingWhitelist , "MechaHound: Minting Close !");'
  says: 'WhitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  fn: 'MintingWhitelist()(bool)'
  is: false
  says: 'At the block MintingWhitelist() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  file: 'contracts/MechaHound.sol'
  lines:
  - 131
  - 132
  has: 'function setStartMintingWhitelist() external onlyOwner {'
  says: 'The owner can reopen it with setStartMintingWhitelist'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6'
  fn: 'owner()(address)'
  is: '0x191da0baf82f46e62d8c88f42f989e6aab2345f9'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(MintingWhitelist , \"MechaHound: Minting Close !\");') that fails at the block ( fn: 'MintingWhitelist()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setStartMintingWhitelist() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "8effbfe64dde8b152b201117ec315fc1f85b3f8cc0b8b30d8c9f602db43284db"
related: []
---

## What happens

MechaHound checks the signer's ECDSA signature for whitelist mints, but whitelist minting is closed. The owner can reopen it; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isMessageValid](https://etherscan.io/address/0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [_setSigner and setStartMintingWhitelist](https://etherscan.io/address/0x45deaee3500ee3c6d44a123357bf1885c1dc8bb6#code) change the signer and reopen whitelist minting, which is closed; only the owner can call them.
- The address recovered in its latest signature check on record is [0xeb07…89aa](https://etherscan.io/address/0xeb07ee24e020f588084563c03e8ddcca0fd589aa), an account without code.

## Reviewer notes

### Mechanism

isMessageValid (contracts/MechaHound.sol, line 93) recovers a signer on line 99 and tests it on line 101 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/MechaHound.sol, line 171) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: MintingWhitelist() is false, so WhitelistMint, the signed entry, reverts at line 56. The owner, an account without code that has sent transactions, can reopen it with setStartMintingWhitelist (line 131); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
