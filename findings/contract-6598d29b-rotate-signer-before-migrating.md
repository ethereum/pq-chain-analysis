---
id: contract-6598d29b-rotate-signer-before-migrating
format: 2
title: Staking pool's signed boosts, now off, stop if its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing users can do today is lost; signed boosts, which the owner switched off, need a new owner
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  code: bytecode
  code_url: https://etherscan.io/address/0x6598d29b85f3e4684cbf464eeb52873173e6a732#code
  proxy_of: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1f016cd55f44865d287070f82614a87be19dd45'
value:
  usd: 5
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: bytecode
checks:
- id: selstake
  selector: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  fn: stakeSig(uint256,uint256,string,bytes)
  says: the implementation has the signed staking function
  for:
  - what
- id: prefix
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash takes the Ethereum signed-message prefix, as for an ECDSA personal signature
  for:
  - evidence-1
  - what
- id: cmpowner
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 6033546001600160a01b031690565b6001600160a01b0316816001600160a01b031614
  says: the recovered address is compared with storage slot 0x33, the Ownable owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 7f496e76616c6964207369676e6174757265000000000000000000000000000000
  says: a failed comparison reverts with Invalid signature
  for:
  - evidence-1
- id: pull
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 33308a6134ae56
  says: stakeSig moves the amount from the caller to the pool
  for:
  - what
- id: selfrom
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 6323b872dd
  says: the token move is a transferFrom
  for:
  - what
- id: onlyowner
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 5b6033546001600160a01b03163314611466
  says: the owner check compares slot 0x33 with the caller
  for:
  - action
  - justification
  - what
- id: setowner
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 5b603380546001600160a01b038381166001600160a01b0319831681179093556040519116919082907f8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0
  says: the ownership transfer writes the new owner into slot 0x33 and emits OwnershipTransferred
  for:
  - action
  - evidence-3
  - justification
- id: seltransfer
  selector: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  fn: transferOwnership(address)
  says: the implementation has transferOwnership
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: owner()(address)
  is: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  says: the pool's owner, whose signature stakeSig checks
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  is: 24
  says: the owner account has sent 24 transactions
  for:
  - action
  - evidence-3
- id: end
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: endBlock()(uint256)
  is: 43082474
  says: staking ends at block 43,082,474, after the pinned block
  for:
  - notes
- id: participants
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: totalParticipants()(uint256)
  is: 4
  says: the pool has 4 participants
  for:
  - notes
- id: tbon
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: tokenBoost()(bool)
  is: true
  says: the token boost flag is on at the block
  for:
  - evidence-2
  - justification
  - what
- id: tbguard
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 8215610c98576101145460ff1615610c9857
  says: stakeSig reverts when its boost argument is non-zero and slot 0x114 is set
  for:
  - evidence-2
  - justification
  - what
- id: boostoff
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  reverts_with: token boost must be disabled
  from: '0x000000000000000000000000000000000000dead'
  says: a signed stake with a boost of 1 is refused at the block
  data: '0x2994247f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-2
  - what
- id: tbsetter
  bytecode: '0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc'
  has: 5b611f396132aa565b610114805460ff1916
  says: the flag's setter calls the owner check and rewrites slot 0x114
  for:
  - what
- id: stakecall
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: stake(uint256)
  args:
  - 1
  reverts_with: '0xfb8f41b20000000000000000000000006598d29b85f3e4684cbf464eeb52873173e6a73200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  says: a plain stake with no signature passes every guard and reaches the token transfer, which fails only for
    lack of allowance
  for:
  - justification
  - what
- id: held
  call: '0xeb9e95835f250040f3fefb3c5a674f9aba8ee6d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  is: 534679859049466
  says: the pool holds 534,679.86 staking tokens
  for:
  - whose
- id: staked
  call: '0x6598d29b85f3e4684cbf464eeb52873173e6a732'
  fn: totalStaked()(uint256)
  is: 36050000000000
  says: users have staked 36,050 tokens; the rest is not their principal
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6598d29b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3/title: tokenBoost() is true, so stakeSig refuses any non-zero signed boost and
    a zero-boost stakeSig equals the unsigned stake(uint256); the card should say signed boosts are switched off
    by the owner (who can turn them back on) and staking needs no signature; direct-path: stake(uint256) stays open
    without a signature, so an owner migration today removes nothing users can do; whose: the pool holds 534,679.86
    tokens against 36,050 staked; most is the reward reserve, so whose is mixe (the card was edited after this answer)'
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staking pool: stakeSig needs the owner''s ECDSA signature for a boost; the owner can transferOwnership
    first. INFORMATIONAL PQ-17 notice, not LOW. Refuter objected that signed boosts are switched off (tokenBoost
    true) and plain stakes need no signature, and that whose is mixed: reader added the checks and text, and set
    whose mixed (534,679.86 held, 36,050 staked). PQ-17 kept: the owner has no direct call granting a boost.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovered signer must equal slot 0x33, the owner (codeless, nonce 24); a boost of 1 reverts with tokenBoost on; onlyOwner flag setter and transferOwnership exist"
  claims: "2a054fde61da47f784fa19ce74caa61b6dff44f05fea564181df0c378bbcdffb"
related: []
---

## What happens

This pool accepts a stake with a boost only when its owner signed it with ECDSA. The owner has switched signed boosts off and can switch them back on; plain stakes need no signature. If the owner's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x268a3c74ae60f40ca3f9c3118a1d9528dc60b7bc#code) compares the recovered signer with the stored owner and reverts with "Invalid signature" otherwise.
- The [pool](https://etherscan.io/address/0x6598d29b85f3e4684cbf464eeb52873173e6a732) refuses any signed boost while its token boost flag is on, as it is today.
- The [owner](https://etherscan.io/address/0xd1f016cd55f44865d287070f82614a87be19dd45) is an account without code that has sent 24 transactions; transferOwnership replaces it.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation (UUPS, OpenZeppelin upgradeable). stakeSig(amount, boost, id, sig) (0x2994247f, body 0x0c31): reentrancy guard; if boost != 0 and slot 0x114 (tokenBoost) is set, revert 'token boost must be disabled'; start time (slot 0x111); end block (slots 0x107/0x109); amount > 0; one-time id (mapping 0x119); then 0x335d hashes caller, amount, boost and id with the signed-message prefix, recovers (precompile call 0x4672, all gas) and requires slot 0x33, the Ownable owner. Then it pulls the amount from the caller with transferFrom. tokenBoost() is true at the block, so only boost 0 passes, which does what stake(uint256) does without a signature (body 0x271c, same guards, no call to 0x335d). The flag's setter 0x672a1739 (0x1f31) is onlyOwner and rewrites slot 0x114, so the owner can reopen signed boosts. transferOwnership is onlyOwner and writes slot 0x33 (0x3725). The owner has no code and nonce 24. Staking is open until block 43,082,474 (4 participants). The pool holds 534,679.86 of its token (test_eth) against 36,050 staked: the rest is the operator's reward reserve, so whose is mixed. Pattern: the key holder is the owner; it has no direct call that does what its signature authorises (a boosted stake for a user), so PQ-17 by 'Choosing between patterns' step 3, not PQ-19, which needs the holder to keep a direct path; the card states the dormancy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the selector 0x1626ba7e is absent and 0x335d only compares the recovered address with slot 0x33.
- Ruled out: a fixed gas amount: the precompile call at 0x4672 forwards GAS.
- Ruled out: a signature held by another party: the signature only authorises the caller's own new stake in the same transaction.
- Ruled out: a closed path: the signed boost is off today, but the owner's setter 0x672a1739 can switch it back on, and staking is open until block 43,082,474.
- Ruled out: signed-shortcut-lost (PQ-19): users keep stake(uint256), but the owner, whose key is checked, has no direct call that grants a boost; the owner's lost act decides the pattern.
- Ruled out: a loss for users today: an eth_call of stake(1) reaches the token transfer (allowance error), and stakeSig with boost 0 does the same as stake.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
