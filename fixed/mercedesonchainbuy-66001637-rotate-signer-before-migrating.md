---
id: mercedesonchainbuy-66001637-rotate-signer-before-migrating
format: 2
title: 'MercedesOnchainBuy: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The sale's endDate (Sep 2024) has passed. The owner or admin can reopen it with updateContractListings."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  name: MercedesOnchainBuy
  code: verified
  code_url: https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b77d6a2dda1343d5e44670a17373f50f1d4589e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use approveAdmin so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 191
  has: address signer = getListingSigner(list);
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 193
  has: require(isAdmin(signer), "Signature invalid or signer is not an admin");
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol
  line: 67
  has: function approveAdmin
  says: approveAdmin changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enddate-gate
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 175
  has: listings.endDate == 0 || listings.endDate >= block.timestamp
  says: buy reverts before recovering the signature unless endDate is 0 or in the future
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: enddate-value
  storage: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  slot: 105
  is: '0x00000000000000000000000000000000000000000000001e0000000066ee36b0'
  says: slot 105's low 64 bits hold endDate = 1,726,887,600 (2024-09-21); the block's timestamp is 1,794,969,479
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: listings-setter
  source: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  file: contracts/mojito/onchain/MercedesOnchainBuy.sol
  line: 429
  has: function updateContractListings
  says: updateContractListings (adminRequired) can set a new endDate
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-safe
  call: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  fn: owner()(address)
  is: '0x2b77D6A2dda1343D5E44670a17373f50f1D4589E'
  says: The owner is a Gnosis Safe
  for:
  - what
  - action
  - evidence-3
  - notes
- id: safe-owners
  call: '0x2b77d6a2dda1343d5e44670a17373f50f1d4589e'
  fn: getOwners()(address[])
  is:
  - '0xd9bccf47bbb5699d5d627c70fc825aa207e35da1'
  - '0xb3eb60b558a572cbb5b48ef6223a1b3d3d52e321'
  - '0xbca02380f237a12c34968a2f63b9219a41fc0de2'
  - '0x2b79d0c91c4c35bd789a4844a64c9dc3f37f1ad2'
  says: The Safe's 4 owners at the block
  for:
  - notes
- id: safe-threshold
  call: '0x2b77d6a2dda1343d5e44670a17373f50f1d4589e'
  fn: getThreshold()(uint256)
  is: '2'
  says: The Safe needs 2 of its 4 owners to act
  for:
  - notes
- id: admin
  call: '0x66001637ca8580cc20667c4b86bd74eb5b78a0b0'
  fn: getAdmins()(address[])
  is:
  - '0x11e18cdb306f5ca94dcf4403e180fe239b6c7e73'
  says: A second account, an EOA, also holds admin and can call updateContractListings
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy recovers via ECDSA and requires isAdmin(signer) (lines 191-193), no 1271 selector; approveAdmin (onlyOwner) lets the live owner contract change the signer set"
  claims: "5c6a650b08dbfcb353ce47a4ee87c183f4693edcb874a4532e1f9f52450c0455"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: endDate 1,726,887,600 is past (slot 105) and gates buy (MercedesOnchainBuy.sol:175); updateContractListings is adminRequired, owner Safe and admin EOA are live"
  claims: "bfecd00f5475a745e8395c5f1cde2388d8fa14437a830c9ab49aab2e5b2f62a5"
related: []
---

## What happens

buy requires endDate == 0 or endDate >= now; endDate is fixed in the past. The owner or an admin can call updateContractListings to set a new endDate; then buy checks an ECDSA signature against the admin set, failing if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [buy](https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code) requires endDate == 0 or endDate >= now before it recovers the signer's ECDSA signature.
- [updateContractListings](https://etherscan.io/address/0x66001637ca8580cc20667c4b86bd74eb5b78a0b0#code) sets a new endDate; the owner or an admin can call it (adminRequired).
- endDate is 1,726,887,600 (2024-09-21); the owner is a 2-of-4 Safe, [0x2b77…589E](https://etherscan.io/address/0x2b77d6a2dda1343d5e44670a17373f50f1d4589e).

## Reviewer notes

### Mechanism

buy (contracts/mojito/onchain/MercedesOnchainBuy.sol, line 167) recovers a signer on line 191 and tests it on line 193 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. approveAdmin (contracts/manifold/libraries-solidity/access/AdminControlUpgradeable.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buy (line 167) requires endDate == 0 or endDate >= now (line 175); endDate is 1,726,887,600, before the block's timestamp. The owner (a 2-of-4 Safe) or admin 0x11E1…7e73 can reopen it with updateContractListings (line 429); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired endDate and the owner/admin's updateContractListings that reopens it; migration notice and rating stand.
