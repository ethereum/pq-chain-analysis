---
id: weapes-6d015a28-rotate-signer-before-migrating
format: 2
title: 'WeApes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is off. If the owner turns it on, an owner key with real code stops whitelist mints; ownership can move first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  name: WeApes
  code: verified
  code_url: https://etherscan.io/address/0x6d015a2824517cc9e7920500f44d48c4a090c4bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  file: contracts/polygon/WeApes.sol
  line: 87
  has: address signer = ECDSA.recover(digest, signature);
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  file: contracts/polygon/WeApes.sol
  line: 88
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  fn: owner()(address)
  is: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
  says: Its owner is 0x564aed71080d74b4550bad82dc0baa12737dcb64 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  file: 'contracts/polygon/WeApes.sol'
  line: 75
  has: 'require(isSaleActive, "Sale is not active yet");'
  says: 'whitelistMint needs the sale active before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  fn: 'isSaleActive()(bool)'
  is: 'false'
  says: 'The sale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  file: 'contracts/polygon/WeApes.sol'
  line: 139
  has: 'function toggleSaleStatus(uint256 m) public onlyOwner {'
  says: 'The owner can turn the sale on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x6d015a2824517cc9e7920500f44d48c4a090c4bb'
  fn: 'owner()(address)'
  is: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x564aed71080d74b4550bad82dc0baa12737dcb64'
  min: 327
  says: 'The account''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: whitelistMint needs isSaleActive (WeApes.sol:75), off, recovers owner (line 88); owner without code can toggleSaleStatus and transferOwnership"
  claims: "b7c2db7b6976ef3269a903e3db4a3748e96e74dee950a90003d5b2d4003d33a0"
related: []
---

## What happens

WeApes' whitelistMint is dormant: the sale is off. The owner can turn it on; then mints need the owner's ECDSA signature, and fail if the owner's account takes real code. EIP-7702 delegations still work. The owner can transfer ownership to another key first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x6d015a2824517cc9e7920500f44d48c4a090c4bb#code) needs the sale active, then checks an ECDSA signature against the owner.
- [toggleSaleStatus](https://etherscan.io/address/0x6d015a2824517cc9e7920500f44d48c4a090c4bb#code) turns the sale on; only the owner can call it.
- The sale is off; the owner and signer is [0x564a…cb64](https://etherscan.io/address/0x564aed71080d74b4550bad82dc0baa12737dcb64), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/polygon/WeApes.sol, line 74) recovers a signer on line 87 and tests it on line 88 against its owner (owner() returns 0x564aed71080d74b4550bad82dc0baa12737dcb64). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSaleActive is false and whitelistMint (line 75) needs it true; the public mint shares the flag. The owner, an account without code that has sent transactions, can call toggleSaleStatus (line 139); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale flag that is off and the owner's toggleSaleStatus that reopens it; migration notice and rating stand.
