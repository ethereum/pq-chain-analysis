---
id: publiclock-03fed578-signed-shortcut-lost
format: 2
title: BAG lock key holders whose accounts take real code lose the signed cancel
status: confirmed
severity: INFORMATIONAL
justification: Only the signed cancel stops for a holder with real code; cancelling directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  name: PublicLock
  code: verified
  code_url: https://etherscan.io/address/0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c#code
  proxy_of: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  copies: 78
  family: 3cabb49a90deca58bc0f3dc7cf0e5308
  upgradeable: 'no'
  admin: '0x859a8886654a209baf9cdea0061ab10d2ec7c408'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell key holders to cancel with cancelAndRefund from their own account once it takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  lines:
  - 2876
  - 2881
  has: ) == _keyOwner, 'INVALID_SIGNATURE'
  says: the off-chain approval is accepted only if ecrecover returns the key owner
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  lines:
  - 2981
  - 2992
  has: consumeOffchainApproval(
  says: cancelAndRefundFor cancels a key on its owner's signed approval
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  lines:
  - 2968
  - 2974
  has: _cancelAndRefund(msg.sender, refund);
  says: cancelAndRefund lets the key owner cancel its own key without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refund-to
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  line: 3077
  has: _transfer(tokenAddress, _keyOwner, refund);
  says: the refund goes to the key owner
  for:
  - what
  - whose
- id: price
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: keyPrice()(uint256)
  args: []
  is: '42000000000000000000'
  says: a key costs 42 tokens
  for:
  - what
- id: token
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: tokenAddress()(address)
  args: []
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: keys are paid in DAI
  for:
  - what
- id: duration
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: expirationDuration()(uint256)
  args: []
  is: '2592000'
  says: a key lasts 30 days
  for:
  - what
- id: supply
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no key has been sold
  for:
  - what
- id: max
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: maxNumberOfKeys()(uint256)
  args: []
  is: '1'
  says: the lock may sell one key
  for:
  - what
- id: alive
  call: '0x03fed578d2c557f6b38b8d9d225383912703293a'
  fn: isAlive()(bool)
  args: []
  is: 'true'
  says: the lock is not disabled
  for:
  - what
- id: cap
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  line: 1619
  has: require(maxNumberOfKeys > _totalSupply, 'LOCK_SOLD_OUT');
  says: a purchase needs the count of keys sold below the cap
  for:
  - what
- id: count
  source: '0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c'
  file: PublicLock.sol
  line: 1966
  has: _totalSupply++;
  says: totalSupply counts every key ever assigned
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03fed578, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Unlock PublicLock whose cancelAndRefundFor needs the key holder''s ECDSA signature, beside
    a direct cancelAndRefund: INFORMATIONAL under PQ-19 (was LOW). Dormant (no key sold, cap 1). Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cancelAndRefundFor needs ecrecover == _keyOwner (PublicLock.sol:2876-2881) over a hash naming the sender; cancelAndRefund (2968-2974) remains; node reads match"
  claims: "bfb36fd7651823678549c5ea9fc03f18a42be2b7edb4d31c5c84f3d002a8d9eb"
related: []
---

## What happens

This lock sells 30-day keys for 42 DAI; none has been sold, and one can still be bought. A holder's ECDSA signature lets an account it names cancel its key and refund the holder. A holder whose account takes real code loses that; cancelling directly still works, as does an EIP-7702 delegation.

## Evidence

- [cancelAndRefundFor](https://etherscan.io/address/0x0a931fd77b38d9319cdec23bf3a90c6c5d34962c#code) needs a signature that ecrecover maps to the key holder; cancelAndRefund lets the holder cancel directly.

## Reviewer notes

### Mechanism

The address is a minimal clone of the PublicLock (version 6) implementation. cancelAndRefundFor (lines 2981-2992) runs the consumeOffchainApproval modifier, which requires ecrecover of the signed approval hash to equal _keyOwner (lines 2876-2881), then cancels the key; _cancelAndRefund pays the refund to the key owner (line 3077). cancelAndRefund (lines 2968-2974) does the same for msg.sender without a signature. The refund value requires a valid key (line 3092). At the block totalSupply is 0 (it only increments, line 1966), maxNumberOfKeys is 1 and isAlive is true, so no key exists yet and purchase (gated by onlyIfAlive and notSoldOut, line 1619) can still sell one.

### Checks

- Header facts: this address alone, at block 26,438,999; 78 addresses run this code.
- Ruled out: an ERC-1271 path for a key holder with code: the modifier only compares the recovered address (lines 2876-2881).
- Ruled out: a closed path: isAlive is true and maxNumberOfKeys (1) is above totalSupply (0), so a key can still be bought and then cancelled by signature.
- Ruled out: a second recovery: the ECDSA library's recover is not called anywhere; ecrecover appears only in the modifier, used only by cancelAndRefundFor.
- Ruled out: other copies: 77 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
