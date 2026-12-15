---
id: uslp-5edb8a19-signed-shortcut-lost
format: 2
title: USLP holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own accounts to real code lose permit; approve keeps the same act open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5edb8a19583974e9bb5fe972840daf5371e4b4f8'
  name: USLP
  code: verified
  code_url: https://etherscan.io/address/0xbb149e03cf18efd7c013e1f00aba2fec018e8713#code
  proxy_of: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  copies: 2
  family: 68fab8a787f035f41f0fc37431ece65d
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their accounts take real code and that approve still works.
evidence_level: source
checks:
- id: proxy-code
  bytecode: '0x5edb8a19583974e9bb5fe972840daf5371e4b4f8'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc545af4
  says: the address's code delegatecalls whatever implementation the EIP-1967 slot holds
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0x5edb8a19583974e9bb5fe972840daf5371e4b4f8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bb149e03cf18efd7c013e1f00aba2fec018e8713'
  says: the EIP-1967 slot points at the USLP implementation
  for:
  - evidence-3
  - what
- id: inherits
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: src/USLP.sol
  line: 9
  has: contract USLP is ERC20, OwnableRoles, Initializable, UUPSUpgradeable {
  says: USLP is the Solady ERC20 with roles, an initializer and UUPS upgrades, and no pause module
  for:
  - what
- id: upgrade
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: src/USLP.sol
  line: 58
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner may replace the implementation
  for:
  - evidence-3
  - what
- id: owner
  call: '0x5edb8a19583974e9bb5fe972840daf5371e4b4f8'
  fn: owner()(address)
  args: []
  is: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  says: the proxy has an owner at the block, who can upgrade it
  for:
  - evidence-3
  - what
- id: init
  storage: '0x5edb8a19583974e9bb5fe972840daf5371e4b4f8'
  slot: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the proxy was initialized (version 1, not initializing)
  for:
  - what
- id: permit-fn
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: deadline
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: lib/solady/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit's time guard is the deadline inside each signature, not stored state
  for:
  - what
- id: permit-recover
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xbb149e03cf18efd7c013e1f00aba2fec018e8713'
  has: 0b135d3f
  absent: true
  says: nor the shifted form some compilers emit for that selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5edb8a19, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the USLP proxy, a Solady ERC-1967 clone
    of 0xbb149e03cf18efd7c013e1f00aba2fec018e8713, has a permit that checks ECDSA only; approve stays open. Live,
    initialized, owner-upgradeable. Reader correction after the card check: the notes'' approve line range is now
    186-208. The refuter agreed; the card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and requires owner (ERC20.sol:448,454), no 1271 in bytecode; approve (186-208) keeps the act; USLP.sol has no pause; proxy, slot and owner read ok"
  claims: "b30521f6dee50c5292a2daca633db74921f812e4372d80c900ec94b7c09f987f"
related: []
---

## What happens

USLP is an ERC-20 token behind an upgradeable proxy. Its permit sets an allowance when an ECDSA signature recovers to the holder; nothing pauses it, so it is live. A holder whose account takes real code loses permit (an EIP-7702 delegation keeps working) and can still call approve itself.

## Evidence

- [permit](https://eth.blockscout.com/address/0xbb149e03CF18EFd7C013e1F00abA2Fec018e8713?tab=contract) recovers the signer with ecrecover and reverts unless it is the holder; it never asks ERC-1271.
- [approve](https://eth.blockscout.com/address/0xbb149e03CF18EFd7C013e1F00abA2Fec018e8713?tab=contract) sets the caller's own allowance with no signature.
- The [proxy](https://etherscan.io/address/0x5edb8a19583974e9bb5fe972840daf5371e4b4f8#code) runs the USLP implementation, which its owner can upgrade.

## Reviewer notes

### Mechanism

The address is a 61-byte ERC-1967 clone: it delegatecalls the implementation stored in the EIP-1967 slot (USLP, Solady ERC20 + OwnableRoles + Initializable + UUPSUpgradeable). permit (Solady ERC20.sol lines 389-466) rejects an expired deadline (415), recovers the EIP-712 digest with a staticcall to precompile 1 forwarding all gas (448), and reverts InvalidPermit unless the result equals owner (454); then it bumps the owner's nonce and writes the allowance. approve (186-208) writes the caller's own allowance with no signature. The guards on the signed path are the deadline and nonce carried by each signature and the fixed Permit2 rule; none is stored state an owner sets. The owner can replace the implementation through upgradeToAndCall (_authorizeUpgrade is onlyOwner, USLP.sol line 58).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for holders with code: the implementation's runtime has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a fixed gas amount: the recovery forwards gas() (ERC20.sol line 448).
- Ruled out: the implementation address as the card's subject: its constructor locks initializers (USLP.sol line 15); this proxy is the address users call.
- Ruled out: Permit2's own signed transfers: they are checked by the Permit2 contract, not this token; Permit2 is only given an infinite allowance here (ERC20.sol line 668).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
