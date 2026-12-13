---
id: ookitokenproxy-0de05f64-signed-shortcut-lost
format: 2
title: OOKI holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit approval is lost; the holder can still call approve directly, so no right
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  name: OokiTokenProxy
  code: verified
  code_url: https://etherscan.io/address/0x5a06e8b21c8362720f6fc5587b22c07c957718e3#code
  proxy_of: '0x5a06e8b21c8362720f6fc5587b22c07c957718e3'
  copies: 2
  family: 1d7f07d151a9dc50b21669a2b90e43a7
  upgradeable: 'yes'
  admin: '0x0a80894a62844e039c8e75e104e6560bbe445e87'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 185
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x5a06e8b21c8362720f6fc5587b22c07c957718e3'
  file: OokiToken.sol
  lines:
  - 940
  - 941
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5a06e8b21c8362720f6fc5587b22c07c957718e3'
  file: OokiToken.sol
  lines:
  - 465
  - 466
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: proxy
  call: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  fn: implementation()(address)
  is: '0x5a06e8b21c8362720f6fc5587b22c07c957718e3'
  says: the proxy runs the OokiToken implementation
  for:
  - evidence-1
  - proxy_of
  - what
- id: slot1
  storage: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  slot: '0x1'
  is: '0x0000000000000000000000005a06e8b21c8362720f6fc5587b22c07c957718e3'
  says: slot 1 of the proxy holds the implementation address
  for:
  - proxy_of
- id: owner
  call: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  fn: owner()(address)
  is: '0x0a80894a62844e039c8e75e104e6560bbe445e87'
  says: the proxy has a set owner who can replace the implementation
  for:
  - upgradeable
- id: replace
  source: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  file: OokiTokenProxy.sol
  lines:
  - 334
  - 337
  has: function replaceImplementation(address impl) public onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: domain
  call: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x26034c380c6b41e6b089f9820e8a2ccbc11ba18ef2554000c27d25b8a1955e54'
  says: permit's domain separator is set at the proxy, so permit is live
  for:
  - what
- id: supply
  call: '0x0de05f6447ab4d22c8827449ee4ba2d5c288379b'
  fn: totalSupply()(uint256)
  is: '5725168700835788687923796896598790'
  says: the token has holders' supply outstanding
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0de05f64, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OOKI token proxy running OokiToken 0x5a06e8b2…: permit checks ecrecover only, no ERC-1271; direct
    approve stays open; owner can replaceImplementation (upgradeable yes). PQ-19, INFORMATIONAL (re-rated from LOW),
    confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (OokiToken.sol:929-943) accepts only ecrecover == owner with no ERC-1271 path; approve (465-466) stays open by direct call; proxy runs this implementation at the block"
  claims: "8806467a49bc729f6d69e7e66df3d2ae7a161ac81102a00a5b8d863a15cab436"
related: []
---

## What happens

The OOKI token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x5a06e8b21c8362720f6fc5587b22c07c957718e3#code) recovers the signer with ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x5a06e8b21c8362720f6fc5587b22c07c957718e3#code) lets the holder set an allowance by calling the token directly.

## Reviewer notes

### Mechanism

The address is OokiTokenProxy: its fallback delegate-calls the implementation stored in slot 1 (implementation() returns 0x5a06e8b2...), and replaceImplementation lets the owner (0x0a80894a..., a contract) swap it. The implementation OokiToken.permit (lines 929-943) builds the EIP-712 digest with the DOMAIN_SEPARATOR set by initialize (set through the proxy at the block), recovers it with ecrecover, requires the result to be non-zero and equal to owner, and calls _approve. There is no ERC-1271 or code-size branch. ERC20.approve (lines 465-468) sets the caller's allowance directly, so a holder whose account takes real code keeps every right and loses only the signed shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit (lines 929-943) calls only ecrecover; a holder with real code is not asked another way.
- Ruled out: an unused implementation: the proxy itself is the token (name() and totalSupply() answer through it, DOMAIN_SEPARATOR is set) and the dossier counts 185 calls in 90 days.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (Solidity ecrecover forwards all gas), and no other party holds a permit it acts on later; a permit is used at once by its submitter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
