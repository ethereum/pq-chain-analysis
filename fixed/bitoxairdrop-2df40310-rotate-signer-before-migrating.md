---
id: bitoxairdrop-2df40310-rotate-signer-before-migrating
format: 2
title: BITOX airdrop's owner must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the owner moves to real code; the owner can first hand ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  name: BITOXAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x2df4031060e27faec80e66380d31b142b7bbfa61#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a fresh key with transferOwnership before the owner account takes real code, and sign
  claims with that key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  file: BITOXAirdrop.sol
  line: 151
  has: ecrecover(keccak256("Signed for Airdrop", address(this), address(token), msg.sender), v, r, s) != owner
  says: a claim is accepted only when the signature recovers to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  file: BITOXAirdrop.sol
  line: 157
  has: token.transferFrom(tokenHolder, msg.sender, amount);
  says: the tokens are pulled from tokenHolder's allowance
  for:
  - what
- id: rotate
  source: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  file: BITOXAirdrop.sol
  lines:
  - 69
  - 73
  has: owner = newOwner;
  says: the owner can install a new owner key by a direct call
  for:
  - action
  - evidence-1
  - justification
- id: unlock
  source: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  file: BITOXAirdrop.sol
  lines:
  - 119
  - 121
  has: locked = false;
  says: the owner can unlock the contract
  for:
  - what
- id: owner
  call: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  fn: owner()(address)
  is: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  says: the owner key at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  is: empty
  says: the owner has no code yet
  for:
  - justification
- id: ownernonce
  nonce: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  min: 96204
  says: the owner key is live and sends transactions
  for:
  - action
- id: locked
  call: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  fn: locked()(bool)
  is: true
  says: the airdrop is locked at the block
  for:
  - what
- id: amount
  call: '0x2df4031060e27faec80e66380d31b142b7bbfa61'
  fn: PER_USER_AMOUNT()(uint256)
  is: '2883000000000000000000'
  says: each claim pays 2,883 BITOX
  for:
  - what
- id: holderbal
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x521aff68ac6f05f36ae75fc786eec3b310baf68b'
  is: '1000000000000000000'
  says: the token holder has 1 BITOX left
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2df40310, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Bitox airdrop claims need the owner''s ECDSA signature; the live owner can rotate
    with transferOwnership; locked and underfunded but reopenable; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airdrop (BITOXAirdrop.sol:151) pays only on a signature recovering to owner, which transferOwnership (line 69) can replace; owner is a live EOA and the path is dormant (locked, holder short)."
  claims: "85bcadce2a7b04013cdc7d7a40a81d9bcbc110cbc0aa9053c061164ade06ab38"
related: []
---

## What happens

This airdrop sends 2,883 BITOX to a caller who shows a signature from the owner key, taken from a holder's allowance. It is locked, and the holder has 1 BITOX left; the owner can unlock it. If the owner moves to real code, its signatures stop counting.

## Evidence

- [airdrop](https://etherscan.io/address/0x2df4031060e27faec80e66380d31b142b7bbfa61#code) pays only when the signature recovers to the stored owner, which transferOwnership can replace.

## Reviewer notes

### Mechanism

airdrop(v,r,s) (line 150) requires the contract unlocked, recovers keccak256('Signed for Airdrop', this, token, msg.sender) with ecrecover and reverts unless it equals owner and the caller has not claimed (lines 151-153); it then marks the caller and pulls PER_USER_AMOUNT (2,883 BITOX) from tokenHolder with transferFrom (line 157). owner is a live EOA (no code, nonce 96,204 at the block) that can call transferOwnership (line 69) directly, so it can install a new signing key at any time, and unlock (line 119). At the block the contract is locked, tokenHolder (an EOA) holds 1 BITOX against an allowance of 72,816,193 BITOX, so a claim would fail on the transfer until the holder is refilled; the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for the owner: airdrop has none (lines 150-159).
- Ruled out: path closed for good: the owner is a live EOA that can unlock, and the holder EOA can be refilled, so the path can reopen.
- Ruled out: breaks by itself: the bytecode passes all remaining gas (GAS before CALL) to the precompile, so no fixed gas amount.
- Ruled out: a direct path for claimants: airdrop is the only function that pays out, and it needs the owner's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
