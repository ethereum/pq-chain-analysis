---
id: cegaentry-7a67d5eb-rotate-signer-before-migrating
format: 2
title: Cega yield claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the yield-claim signer moves its account to real code; a Cega admin can set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  name: CegaEntry
  project: cega
  code: verified
  code_url: https://etherscan.io/address/0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new yield-claim signer with updateYieldClaimSigner before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: route-claim
  call: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x5f471093'
  is: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  says: this contract runs claimPendleYield from facet 0xd9c16c27
  for:
  - evidence-1
  - what
- id: route-rotate
  call: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x461d8ab2'
  is: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  says: this contract runs updateYieldClaimSigner from the same facet
  for:
  - action
  - evidence-2
- id: fallback
  source: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  file: contracts/cega-entry/CegaEntry.sol
  lines:
  - 37
  - 51
  has: let result := delegatecall(
  says: the diamond delegate-calls the facet registered for the selector, so the facet runs on this contract's storage
  for:
  - notes
- id: recover
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  line: 73
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  line: 74
  has: require(signer == yieldClaimSigner, Errors.INVALID_SIGNATURE);
  says: the recovered address must be the stored yield-claim signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  line: 92
  has: treasury.withdraw(syToken, user, newYield, false);
  says: a valid claim has the treasury pay the yield to the user
  for:
  - what
- id: rotate
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  lines:
  - 101
  - 104
  has: function updateYieldClaimSigner(address signer) external onlyCegaAdmin {
  says: a Cega admin can replace the stored yield-claim signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  lines:
  - 33
  - 37
  has: IACLManager(addressManager.getACLManager()).isCegaAdmin(msg.sender),
  says: the setter is open to addresses the ACL manager reports as Cega admins
  for:
  - justification
- id: signer
  call: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  fn: getYieldClaimSigner()(address)
  is: '0x06fc424018c44ff53037e9c11befd175b2b4d635'
  says: the yield-claim signer stored in this contract
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x06fc424018c44ff53037e9c11befd175b2b4d635'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x06fc424018c44ff53037e9c11befd175b2b4d635'
  is: 0
  says: the signer account has never sent a transaction, so its key is presumed live
  for:
  - notes
- id: in-use
  call: '0x1ddf7c4c98a78b492bb4a2881358f183d94c9806'
  fn: getCegaEntry()(address)
  is: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  says: Cega's address manager names this address as its entry contract
  for:
  - notes
- id: acl
  call: '0x1ddf7c4c98a78b492bb4a2881358f183d94c9806'
  fn: getACLManager()(address)
  is: '0x954939b7bea8c79e337ba11f42e55c639928b4df'
  says: the ACL manager that decides who is a Cega admin
  for:
  - notes
- id: owner
  storage: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  slot: '0x11cac52ac9aac3f05b98c564845f9cbef3a9feb42b2c77780d0605eb87044b27'
  is: '0x0000000000000000000000001ddf7c4c98a78b492bb4a2881358f183d94c9806'
  says: the diamond's contract owner, who can cut facets, is the address manager
  for:
  - notes
- id: ecdsa-lib
  source: '0xd9c16c27a44c45683e0c5ed375443e5e19c883bb'
  file: contracts/cega-strategies/common/PendleEntry.sol
  line: 5
  has: import { ECDSA } from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
  says: the facet uses the OpenZeppelin ECDSA library, which has no ERC-1271 path
  for:
  - notes
- id: name
  source: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  file: contracts/cega-entry/CegaEntry.sol
  line: 13
  has: contract CegaEntry is ICegaEntry {
  says: the verified source names the contract CegaEntry
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7a67d5eb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (Cega admin role holders not fully established): Cega entry diamond
    pays yield on the stored yield-claim signer''s ECDSA signature; a Cega admin (a live Safe) can updateYieldClaimSigner.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "65401664f235f38d13761f341e7be46f14fb15c3242135130d43df44897532bf"
related: []
---

## What happens

Cega's entry contract pays a user's Pendle yield from the treasury when one stored signer signs the amount with ECDSA. If that signer's account takes real code, claims fail until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- [claimPendleYield](https://etherscan.io/address/0xd9c16c27a44c45683e0c5ed375443e5e19c883bb#code), which this contract runs, recovers each signature with ECDSA and requires the stored yield-claim signer.
- The stored [yield-claim signer](https://etherscan.io/address/0x06fc424018c44ff53037e9c11befd175b2b4d635) is an account without code; Cega admins can replace it with updateYieldClaimSigner.

## Reviewer notes

### Mechanism

CegaEntry is a diamond: its fallback (lines 37-49) delegate-calls the facet registered for the selector. facetAddress returns facet 0xd9c16c27 for claimPendleYield (0x5f471093), updateYieldClaimSigner and getYieldClaimSigner. claimPendleYield (PendleEntry.sol 53-96) checks equal array lengths, then for each entry builds an eth-signed hash of (yt, user, amount, chainid), recovers it with OpenZeppelin ECDSA.recover (line 73), requires the result to equal yieldClaimSigner from this contract's storage (line 74), requires the new amount above what was claimed, redeems the YT interest to the treasury and calls treasury.withdraw to pay the user (line 92). Guards on the path: nonReentrant, the length check, the signer comparison and the claimed-amount check; there is no pause flag or deadline. updateYieldClaimSigner (lines 101-107) is gated by onlyCegaAdmin (lines 33-37), which asks the ACL manager 0x954939b7 named by the address manager 0x1ddf7c4c (an immutable of the facet). The diamond's contract owner (diamondCut) is the address manager, read from the proxy storage slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the facet uses OpenZeppelin ECDSA.recover only (lines 5, 73-74), so the notice stands.
- Ruled out: an unset or contract signer: getYieldClaimSigner returns 0x06fc4240…, which has no code and nonce 0 at the block (a key that never sent a transaction is presumed live).
- Ruled out: this address not in use: the address manager's getCegaEntry() returns this address at the block.
- Ruled out: a rated issue: the recovery forwards all gas through the diamond's delegatecall(gas(), …) and the OpenZeppelin library, so no fixed gas amount; no transaction of this address was replayed (no study leads for this row).
- Ruled out: the facet 0xd9c16c27 itself: it is judged on its own row; this card covers the diamond, whose storage holds the signer.

### Questions

- Which addresses hold the Cega admin role (role 0x115bdf2f…) in the ACL manager 0x954939b7bea8c79e337ba11f42e55c639928b4df at block 26,438,999? The role is not enumerable and its grants are only in RoleGranted logs; the card presumes a live admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
