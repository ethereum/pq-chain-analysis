---
id: okratoken-a8167088-signed-shortcut-lost
format: 2
title: OKRA holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder with real code loses delegation by signature and still delegates by
  a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa81670885047a2362d748536b54c1687e41ba35c'
  name: OKraToken
  code: verified
  code_url: https://etherscan.io/address/0xa81670885047a2362d748536b54c1687e41ba35c#code
  copies: 1
  admin: '0xcfa9f32a972232010f5800b886c9ebbbd088bd55'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct call to delegate once their account has real code; signed delegations
  stop for them.
evidence_level: source
checks:
- id: recover
  source: '0xa81670885047a2362d748536b54c1687e41ba35c'
  file: OKraToken.sol
  line: 996
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer of the delegation with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa81670885047a2362d748536b54c1687e41ba35c'
  file: OKraToken.sol
  line: 997
  has: 'require(signatory != address(0), "OKRA::delegateBySig: invalid signature");'
  says: a recovery that returns the zero address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: apply
  source: '0xa81670885047a2362d748536b54c1687e41ba35c'
  file: OKraToken.sol
  line: 1000
  has: return _delegate(signatory, delegatee);
  says: the recovered signer is the account whose delegate is set
  for:
  - evidence-1
  - what
- id: direct
  source: '0xa81670885047a2362d748536b54c1687e41ba35c'
  file: OKraToken.sol
  lines:
  - 947
  - 949
  has: return _delegate(msg.sender, delegatee);
  says: delegate sets the caller's delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-live
  selector: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: delegate(address)
  says: the direct delegate function is in the code that runs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-live
  selector: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the signed delegation function is in the code that runs
  for:
  - what
- id: symbol
  call: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: symbol()(string)
  is: OKRA
  says: the token's symbol is OKRA
  for:
  - what
- id: supply
  call: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: owner()(address)
  is: '0xcfa9f32a972232010f5800b886c9ebbbd088bd55'
  says: the token's owner at the block
  for:
  - what
- id: owner-code
  code: '0xcfa9f32a972232010f5800b886c9ebbbd088bd55'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: minter
  call: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: isMinter(address)(bool)
  args:
  - '0xcfa9f32a972232010f5800b886c9ebbbd088bd55'
  is: 'true'
  says: the owner holds the minter role
  for:
  - what
- id: mintable
  call: '0xa81670885047a2362d748536b54c1687e41ba35c'
  fn: mintable()(bool)
  is: 'true'
  says: minting is switched on
  for:
  - what
- id: mintfn
  source: '0xa81670885047a2362d748536b54c1687e41ba35c'
  file: OKraToken.sol
  lines:
  - 885
  - 887
  has: _mint(_to, _amount);
  says: a minter mints tokens while mintable is on
  for:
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
- who: r-a8167088, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "52bc580566d479f69f9da4e689047e45e7f7cf4af5c2733e6126e94870076c61"
related: []
---

## What happens

OKRA holders delegate votes by a direct call or by an ECDSA signature anyone can submit. No OKRA exists at the block; the owner, an account without real code, holds the minter role and can mint. A holder whose account takes real code can no longer delegate by signature; a direct call still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xa81670885047a2362d748536b54c1687e41ba35c#code) recovers the signer with ecrecover, rejects the zero address and sets that signer's delegate.
- [delegate](https://etherscan.io/address/0xa81670885047a2362d748536b54c1687e41ba35c#code) sets the caller's delegate and takes no signature.

## Reviewer notes

### Mechanism

delegateBySig (OKraToken.sol, lines 960-1001) builds an EIP-712 digest over the token name, chain id and this address, calls ecrecover (line 996), requires a non-zero result (line 997), checks and bumps nonces[signatory] (line 998) and the expiry (line 999), then calls _delegate(signatory, delegatee) (line 1000). Those are the only guards: no pause, role or modifier sits on delegateBySig or delegate. Under EIP-8151 a signer with real code recovers to zero and line 997 reverts; an EIP-7702 delegation still recovers. delegate (lines 947-949) calls _delegate(msg.sender, delegatee) with no signature, so the same act stays open. The recovery is a plain Solidity 0.6.12 ecrecover with no fixed gas amount. A delegation already written stays in _delegates; nothing re-checks the signature. At the block totalSupply() is 0, so no holder has votes today; mintable() is true and the owner, an address with no code, is a minter, so mint (lines 885-893) can create tokens again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: delegateBySig has none (lines 960-1001); the source's only ecrecover is at line 996.
- Ruled out: no direct path: delegate(address) at lines 947-949 sets the caller's delegate, and its selector is in the runtime code.
- Ruled out: a path closed for good: delegateBySig has no pause or switch; the supply is zero, but the owner holds the minter role with minting on, so tokens can exist again.
- Ruled out: a signature re-checked later: the signature is used once and the result stored in _delegates; no other function recovers.
- Ruled out: breaking by itself: the recovery is the high-level ecrecover with all gas forwarded; the dossier lists no replays.
- Ruled out: value: the address holds $0 of priced assets at the block and its own OKRA balance is 0, so whose is left empty; other unpriced tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
