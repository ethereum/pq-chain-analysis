---
id: bladerunnerpunkbacks-0c65c305-rotate-signer-before-migrating
format: 2
title: 'BladeRunnerPunkBacks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The mint price expired. If the admin sets a new one, a signer with real code breaks mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  name: BladeRunnerPunkBacks
  code: verified
  code_url: https://etherscan.io/address/0x0c65c3051056df153f1c12e57a070b8d9d4d4059#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  file: BladeRunnerPunkBacks.sol
  line: 125
  has: return keccak256(abi.encodePacked(minter, amount, slotId, validUntil)).toEthSignedMessageHash().recover(signat
  says: _canMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  file: BladeRunnerPunkBacks.sol
  line: 87
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xeb915d5cb9fd48a2265d07039a475439765ce677'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: price-condition
  source: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  file: BladeRunnerPunkBacks.sol
  line: 110
  has: 'require(block.timestamp <= _priceValidUntil, "NFT: The price has expired");'
  says: mint runs only while the price is valid
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: price-expired
  call: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  fn: price()(uint256,uint256)
  is:
  - '20000000000000000'
  - '1672524000'
  says: The price is valid until 2022-12-31, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply
  call: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  fn: totalSupply()(uint256)
  is: '824'
  says: 824 of 10,000 tokens exist
  for:
  - notes
- id: price-setter
  source: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  file: BladeRunnerPunkBacks.sol
  lines:
  - 75
  - 77
  has: function setPrice(uint256 mintPrice, uint256 priceValidUntil) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: An admin can renew the price date
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: admin-count
  call: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: The admin role has one member
  for:
  - evidence-3
  - notes
- id: admin
  call: '0x0c65c3051056df153f1c12e57a070b8d9d4d4059'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x57d179428d721fddfbb3d8baf017b078ef2ce6d9'
  says: The admin can renew the price and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: admin-code
  code: '0x57d179428d721fddfbb3d8baf017b078ef2ce6d9'
  is: empty
  says: The admin is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0x57d179428d721fddfbb3d8baf017b078ef2ce6d9'
  min: 1
  says: The admin has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: mint needs a valid price date (line 110), expired 2022-12-31; the single EOA admin can setPrice and changeSigner (lines 75,87)"
  claims: "f5211f03731718987f852ec5489a248981ac724e839b22158e72b0fa82b3adb6"
related: []
---

## What happens

BladeRunnerPunkBacks's only signed function, mint, is closed: its price expired at the end of 2022. The admin can renew it; then mint needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The admin can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x0c65c3051056df153f1c12e57a070b8d9d4d4059#code) recovers the signature with ECDSA against the stored signer and runs only while the price is valid.
- [changeSigner and setPrice](https://etherscan.io/address/0x0c65c3051056df153f1c12e57a070b8d9d4d4059#code) replace the signer and renew the price; only an admin role holder can call them.
- The price expired on 2022-12-31; the one admin is [0x57d1…e6d9](https://etherscan.io/address/0x57d179428d721fddfbb3d8baf017b078ef2ce6d9), an account without code.

## Reviewer notes

### Mechanism

_canMint (BladeRunnerPunkBacks.sol, line 124) recovers a signer on line 125 and tests it on line 125 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (BladeRunnerPunkBacks.sol, line 87) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: price() gives a valid-until of 1672524000 (2022-12-31), and mint requires block.timestamp <= _priceValidUntil (line 110); a signed deadline cannot extend it. Supply leaves room (824 of 10,000). The admin role has one member, an account without code that has sent transactions; it can renew the date with setPrice (lines 75-77); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired mint price and the admin's way to renew it; migration notice and rating stand.
