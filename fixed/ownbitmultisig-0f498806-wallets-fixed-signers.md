---
id: ownbitmultisig-0f498806-wallets-fixed-signers
format: 2
title: Ownbit wallet locks its funds if all four owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners move their accounts to real code, and any owner can move the funds to
  a new wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  name: OwnbitMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x0f498806617efa9c5fbd201320d21d43dd47bf00#code
  copies: 66
  family: cd492812da255621bb27b42fff2f5b85
  upgradeable: 'no'
value:
  usd: 4607
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have an owner move this wallet's funds to a wallet with changeable owners before all four owner accounts
  take real code.
evidence_level: source
checks:
- id: spend-sig
  source: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  file: OwnbitMultiSig.sol
  line: 135
  has: require(_validSignature(address(0x0), destination, value, vs, rs, ss), "invalid signatures");
  says: spending ETH needs valid owner signatures
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  file: OwnbitMultiSig.sol
  line: 210
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  file: OwnbitMultiSig.sol
  line: 228
  has: if (ownerBlockMap[addrs[i]] == 0) {
  says: each recovered address must be an owner
  for:
  - evidence-1
  - justification
  - what
- id: fixed-owners
  source: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  file: OwnbitMultiSig.sol
  lines:
  - 75
  - 84
  has: owners = _owners;
  says: the owners are set in the constructor
  for:
  - action
  - evidence-1
  - what
- id: min-one
  source: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  file: OwnbitMultiSig.sol
  lines:
  - 179
  - 197
  has: return 1;
  says: inactive owners drop out of the count, but one signature is always needed
  for:
  - what
- id: owners
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getOwners()(address[])
  is:
  - '0x98e5d4dd3168d6918d4792e3a61440a26155e911'
  - '0xd5f84bc48d66f5fb6325d422fb21614927755558'
  - '0x78b6b4f33c8f66e74d81adef8d75e3f2032288d9'
  - '0xef815fb4c21cceb606697352e0a9d51b259dc913'
  says: the wallet has four owners
  for:
  - action
  - what
  - whose
- id: req
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getRequired()(uint256)
  is: 3
  says: the nominal threshold is three
  for:
  - notes
- id: req-inactive
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getRequiredWithoutInactive()(uint256)
  is: 1
  says: with inactive owners dropped, one signature is needed
  for:
  - action
  - justification
  - what
- id: blk0
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0x98e5d4dd3168d6918d4792e3a61440a26155e911'
  is: 13215596
  says: owner 1 last active at block 13,215,596
  for:
  - what
- id: blk1
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0xd5f84bc48d66f5fb6325d422fb21614927755558'
  is: 13215596
  says: owner 2 last active at block 13,215,596
  for:
  - what
- id: blk2
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0x78b6b4f33c8f66e74d81adef8d75e3f2032288d9'
  is: 12727781
  says: owner 3 last active at block 12,727,781
  for:
  - what
- id: blk3
  call: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  fn: getOwnerBlock(address)(uint256)
  args:
  - '0xef815fb4c21cceb606697352e0a9d51b259dc913'
  is: 13215596
  says: owner 4 last active at block 13,215,596
  for:
  - what
- id: c0
  code: '0x98e5d4dd3168d6918d4792e3a61440a26155e911'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: c1
  code: '0xd5f84bc48d66f5fb6325d422fb21614927755558'
  is: delegation
  says: owner 2 holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: c2
  code: '0x78b6b4f33c8f66e74d81adef8d75e3f2032288d9'
  is: empty
  says: owner 3 has no code
  for:
  - what
- id: c3
  code: '0xef815fb4c21cceb606697352e0a9d51b259dc913'
  is: empty
  says: owner 4 has no code
  for:
  - what
- id: no-1271
  bytecode: '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f498806617efa9c5fbd201320d21d43dd47bf00'
  is: '2553046405678851914'
  says: the wallet holds 2.55 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB8b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit 4-owner wallet (2.55 ETH): owners fixed; all four owners are past the inactivity window,
    so one owner''s ECDSA signature already suffices; spend has no caller restriction and no ERC-1271. It locks
    only once all four owners take real code (one already runs an EIP-7702 delegation, which still recovers). Re-rated
    HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the four owners lose; anyone, an owner included, sends spend (OwnbitMultiSig.sol:132, no caller check) after calling the signing owners' wallets, which vouch for the signatures that _validSignature recovers (line 210); ETH goes to a destination the owners sign (line 138), or by spendAny's full-gas call (line 167)."
related: []
---

## What happens

This Ownbit wallet holds 2.55 ETH and spends only on ECDSA signatures of its four owners, fixed at deployment; anyone can relay them. No owner has been active for 3,000,000 blocks, so one signature now suffices; funds lock once all four accounts take real code. An EIP-7702 delegation still works.

## Evidence

- [spend and _validSignature](https://etherscan.io/address/0x0f498806617efa9c5fbd201320d21d43dd47bf00#code) recover each signature with ecrecover and accept only owners set in the constructor.

## Reviewer notes

### Mechanism

spend, spendERC20 and spendAny (lines 132-170) call _validSignature (lines 201-219), which recovers each signature with ecrecover (line 210) and requires every recovered address to be a distinct owner (line 228). There is no caller check: anyone can submit the signatures. The owners are written only in the constructor (line 83); no function adds or replaces one. The number of signatures needed is getRequiredWithoutInactive (lines 179-197): owners not active for 3,000,000 blocks drop out of the count, and at least one signature is always needed. At the block getRequired is 3 but all four owners were last active at or before block 13,215,596, so one signature suffices. An owner whose account takes real code recovers to nothing under EIP-8151 and can no longer sign; once all four do, nothing moves the funds. One owner (0xd5f84bc4...) holds an EIP-7702 delegation, which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 66 addresses run this code.
- Ruled out: Same act by direct call: spend has no caller path; active() only marks an owner active and moves nothing.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: A replaceable owner set: owners are assigned only in the constructor (line 83).
- Ruled out: The 65 other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
