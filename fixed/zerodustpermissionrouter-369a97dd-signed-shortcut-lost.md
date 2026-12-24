---
id: zerodustpermissionrouter-369a97dd-signed-shortcut-lost
format: 2
title: ZeroDust's sponsored sweep stops for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sponsor's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  name: ZeroDustPermissionRouter
  project: zerodust
  code: verified
  code_url: https://etherscan.io/address/0x369a97dd256f7eb37ff7116c4ecbd50318ebb286#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to sweep before moving their accounts to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: sponsor
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  line: 452
  has: if (msg.sender != SPONSOR_1 && msg.sender != SPONSOR_2 && msg.sender != SPONSOR_3) revert NotSponsor();
  says: only the immutable sponsors may call sweep
  for:
  - evidence-2
  - justification
  - what
- id: count
  call: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  fn: SPONSOR_COUNT()(uint256)
  is: '1'
  says: the router has one sponsor
  for:
  - evidence-2
  - what
- id: redeem
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  lines:
  - 262
  - 264
  has: _redeem(permissionContext, s.user, amount);
  says: the user's whole balance is pulled from its own account through the permission during the sweep
  for:
  - what
  - whose
- id: verify
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  lines:
  - 421
  - 422
  has: if (signer != s.user) revert InvalidSignature();
  says: the recovered address must be the user named in the intent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  lines:
  - 444
  - 445
  has: address signer = ecrecover(digest, v, r, s);
  says: the signature is checked with ecrecover and an empty answer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the router never asks an account through ERC-1271
  for:
  - evidence-1
- id: keeps
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  line: 294
  has: if (address(this).balance != routerBalanceBefore) revert RouterBalanceChanged();
  says: the router keeps nothing from a sweep
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  is: '0'
  says: the router holds no ETH at the block
  for:
  - evidence-2
  - whose
- id: name
  call: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  fn: NAME()(string)
  is: ZeroDust
  says: the contract names itself ZeroDust
  for:
  - project
- id: fee-reserve
  source: '0x369a97dd256f7eb37ff7116c4ecbd50318ebb286'
  file: src/ZeroDustPermissionRouter.sol
  line: 291
  has: _sendETH(msg.sender, feeReserve);
  says: sweep sends the fee reserve to the sender, the sponsor
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-369a97dd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZeroDust permission router: the sponsor-only sweep (check sponsor, line 452; one sponsor at the
    block, check count) accepts only the user''s own ECDSA signature; the user''s ETH stays in its own account;
    0 ETH held. Re-keyed to signed-shortcut-lost (PQ-19). INFORMATIONAL migration notice with unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209): the user who loses the sweep is the signer and only the
    sponsor sends it, so it stays in findings/ until the owner rules (#3673). Refuter agreed with the earlier text.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ZeroDust permission router: the sponsor-only sweep (check sponsor, line 452; one sponsor at the block, check count) accepts only the user's own ECDSA signature; the user's ETH stays in its own account; 0 ETH held. Re-keyed to signed-shortcut-lost (PQ-19). INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the user who loses the sweep is the signer and only the sponsor sends it, so it stays in findings/ until the owner rules (#3673). Refuter agreed with the earlier text."
  claims: "689f83c4db7ec1ec6a8efb2c287f3325082f387acd5939b4e79f2ab6739283c0"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the sponsor sends sweep and receives the fee reserve, so it can call the user's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the sponsor's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "7029e8b8db10da18117a1735b8e6652f0356056931df3e809c46248ddeb5fa22"

related: []
---

## What happens

ZeroDust's router lets its sponsor empty a user's ETH through a MetaMask permission, if the user's ECDSA signature recovers to it. Real code at the account recovers nothing; an EIP-7702 delegation works. The sponsor earns the fee and can call the signer's wallet first.

## Evidence

- [sweep](https://etherscan.io/address/0x369a97dd256f7eb37ff7116c4ecbd50318ebb286#code) checks the user's signature with ecrecover only, and refuses an empty answer.
- [The router](https://etherscan.io/address/0x369a97dd256f7eb37ff7116c4ecbd50318ebb286#code) holds no ETH and keeps nothing from a sweep; only its one sponsor may call it.

## Reviewer notes

### Mechanism

sweep (lines 214-314) is callable only by the immutable sponsors (_onlySponsor, lines 451-454; SPONSOR_COUNT is 1 at the block, sponsor 0x01ed5c94de39e73c986b98b85c2c0a3d1bedff7d, an EOA with nonce 15). _verifySig (lines 414-423) hashes the signed SweepBatch and requires _recoverSigner == s.user; _recoverSigner (lines 432-447) calls ecrecover with all gas and reverts on address(0). Then _checkPermission requires one delegation from s.user to this router, and _redeem has MetaMask's DelegationManager pull s.user's whole balance here (lines 262-266), which goes to the signed destination or bridge call, the fee reserve to the sponsor; the router's balance must end where it started (line 294). Under EIP-8151 an s.user whose account has real code (not a delegation) recovers nothing and sweep reverts InvalidSignature. Nothing is held by the router; the user's ETH stays in its own account, which can still move it by its own transaction. Under the amended text a vouch needs the user's code to run earlier in the same transaction, but only the sponsor sends sweep, so the user cannot make that happen itself; it loses the sponsored sweep, not its ETH. The sponsor sends the call and its side earns the fee reserve (sweep sends the fee reserve to the sender, the sponsor (check fee-reserve)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: the ERC-1271 selector 0x1626ba7e is absent from the runtime code and _verifySig has only ecrecover (lines 414-423).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all gas (line 444); nothing fails here under the change with nobody migrating.
- Ruled out: an upgrade or admin path: the code has no owner, no proxy and immutable sponsors and bounds (comment line 28; the tool read no proxy slots and no owner).
- Ruled out: locked funds: the router keeps nothing (line 294) and holds 0 ETH at the block; the balance swept stays in the user's own account until a sweep runs.
- Ruled out: MetaMask accounts deployed as real code at a factory address cannot use the router today either (no key recovers to them); that is not a change EIP-8151 makes.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
