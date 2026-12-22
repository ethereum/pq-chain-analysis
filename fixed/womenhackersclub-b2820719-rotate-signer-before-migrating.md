---
id: womenhackersclub-b2820719-rotate-signer-before-migrating
format: 2
title: 'WomenHackersClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code stops the signed mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  name: WomenHackersClub
  code: verified
  code_url: https://etherscan.io/address/0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9#code
  copies: 2
  family: 1ab2a84125471aff70e093b9ec87046a
  upgradeable: 'no'
  admin: '0x9fc65849b04b21d11c92adb07329c163933c15e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: contracts/WomenHackersClub_v6.sol
  line: 165
  has: address signer = ecrecover(hash, v, r, s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: contracts/WomenHackersClub_v6.sol
  line: 166
  has: require(signer != address(0), "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: contracts/WomenHackersClub_v6.sol
  line: 139
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  fn: signingAddress()(address)
  is: '0x1048ded3a542e064c82161ab8840152393e0477e'
  says: The signer it keeps in storage is 0x1048ded3a542e064c82161ab8840152393e0477e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1048ded3a542e064c82161ab8840152393e0477e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: 'contracts/WomenHackersClub_v6.sol'
  line: 39
  has: 'require(PresaleIsActive, "Presale not active");'
  says: 'allowlistMint needs the presale active before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  fn: 'PresaleIsActive()(bool)'
  is: 'false'
  says: 'The presale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: 'contracts/WomenHackersClub_v6.sol'
  line: 135
  has: 'function togglePresale() public onlyOwner {'
  says: 'The owner can turn the presale on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  fn: 'owner()(address)'
  is: '0x9fc65849b04b21d11c92adb07329c163933c15e4'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x9fc65849b04b21d11c92adb07329c163933c15e4'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x9fc65849b04b21d11c92adb07329c163933c15e4'
  min: 40
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: guard-mintpass
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: 'contracts/WomenHackersClub_v6.sol'
  line: 49
  has: 'require(PresaleIsActive, "Presale not active");'
  says: 'mintpassMint needs the same flag'
  for:
  - what
  - evidence-1
  - notes
- id: guard-claim
  source: '0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9'
  file: 'contracts/WomenHackersClub_v6.sol'
  line: 59
  has: 'require(PresaleIsActive, "Presale not active");'
  says: 'claim needs the same flag'
  for:
  - what
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: PresaleIsActive false guards allowlistMint/mintpassMint/claim; owner EOA has togglePresale and setSigningAddress; ecrecover vs stored signer, no 1271"
  claims: "72622f27c104906b63d8f026caccfc4b2cbe9a038b2c84a1986621b1c174cab4"
related: []
---

## What happens

WomenHackersClub's allowlistMint, mintpassMint and claim are dormant: the presale is off. The owner can turn it on; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [allowlistMint, mintpassMint and claim](https://etherscan.io/address/0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9#code) need the presale active, then check an ECDSA signature against the stored signer.
- [togglePresale and setSigningAddress](https://etherscan.io/address/0xb282071972ee5f9d0b438e9468a62a17bc4e5ad9#code) reopen the presale and replace the signer; only the owner can call them.
- The presale is off; the owner is [0x9fc6…15e4](https://etherscan.io/address/0x9fc65849b04b21d11c92adb07329c163933c15e4), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/WomenHackersClub_v6.sol, line 162) recovers a signer on line 165 and tests it on line 166 against the signer it keeps in storage (signingAddress() returns 0x1048ded3a542e064c82161ab8840152393e0477e). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/WomenHackersClub_v6.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PresaleIsActive is false and allowlistMint, mintpassMint and claim (lines 39, 49, 59) need it. The owner, an account without code that has sent transactions, can call togglePresale (line 135); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale flag that is off and the owner's togglePresale that reopens it; migration notice and rating stand.
