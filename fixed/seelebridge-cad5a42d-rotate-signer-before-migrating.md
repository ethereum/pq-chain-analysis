---
id: seelebridge-cad5a42d-rotate-signer-before-migrating
format: 2
title: Seele bridge validators must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the validators or the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcad5a42d74f66d96650fdf1a1b1d738dedb7d876'
  name: SeeleBridge
  code: verified
  code_url: https://etherscan.io/address/0xa626ca81567c741242d159d22617f5546cafbd4b#code
  proxy_of: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  copies: 2
  family: 374885151ae28d9077a0809096fb2898
  upgradeable: 'yes'
  admin: '0x32462e97ea079312d715db9f045aae0ff357db97'
value:
  usd: 71081
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's key with updateValset before that validator moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 1669
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: each validator must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 1744
  has: cumulativePower > _powerThreshold,
  says: signing validators must hold more than the threshold of power
  for:
  - what
- id: rotate
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 1755
  has: function updateValset(
  says: updateValset replaces the validator set
  for:
  - action
  - evidence-1
  - justification
- id: rotate-store
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 1825
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset stores the new set's checkpoint after the current set signs
  for:
  - action
  - evidence-1
- id: reinit
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 1595
  has: ) external onlyOwner {
  says: the owner can call the second initialize, which sets a new validator checkpoint
  for:
  - justification
- id: owner
  call: '0xcad5a42d74f66d96650fdf1a1b1d738dedb7d876'
  fn: owner()(address)
  is: '0x86601ae7c5275a025c2c8c15940eb8d967975130'
  says: the bridge's owner at the block
  for:
  - justification
  - what
- id: owner-eoa
  nonce: '0x86601ae7c5275a025c2c8c15940eb8d967975130'
  min: 464
  says: the owner is a live account that has sent transactions
  for:
  - justification
  - what
- id: deposit
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 2136
  has: IERC20(_tokenContract).safeTransferFrom(
  says: sendToSeele takes users' tokens into the bridge
  for:
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcad5a42d74f66d96650fdf1a1b1d738dedb7d876'
  is: '71152016559'
  says: the bridge holds about 71,152 USDT
  for:
  - what
  - whose
- id: batch-now
  call: '0xcad5a42d74f66d96650fdf1a1b1d738dedb7d876'
  fn: state_lastBatchNonces(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '387'
  says: the last USDT batch nonce at the block is 387
  for:
  - what
- id: batch-2023
  call: '0xcad5a42d74f66d96650fdf1a1b1d738dedb7d876'
  fn: state_lastBatchNonces(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '387'
  at: 17100000
  says: and it was already 387 at block 17,100,000
  for:
  - what
- id: withdraw
  source: '0xa626ca81567c741242d159d22617f5546cafbd4b'
  file: SeeleBridge.sol
  line: 2221
  has: function withdraw(address token, uint256 amount) public onlyOwner {
  says: the owner can withdraw any token without signatures
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cad5a42d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the bridge has been dormant since 2023 (no recovery after block 17.1M, 0 calls in 90
    days) and the card should say so; it should also say the owner can withdraw any token alone (line 2221) (the
    card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Seele bridge (EIP-1967 proxy to SeeleBridge, a Gravity-bridge fork): submitBatch and submitLogicCall
    pay out only when validators holding over the power threshold (50) sign, each recovered with ecrecover in verifySig;
    updateValset installs a new set the current one signs, and the owner (a live account, nonce 464) can also reset
    the set through the second initialize. A validator that takes real code stops counting: a migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL. The refuter objected that the card hid the bridge''s state and the
    owner''s withdraw; the reader agreed and corrected it: a third sentence says no USDT batch has paid out since
    block 17,100,000 (state_lastBatchNonces is 387 there and at the block, both checked; deposits went on later,
    eventNonce 14,966 to 15,000) and that the owner can withdraw any token alone (line 2221). The open question
    on the validator set''s members stays; the card stays a candidate.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (SeeleBridge.sol:1669) compares each validator with ecrecover for submitBatch/submitLogicCall; updateValset and the owner's initialize (line 1595) replace the set."
  claims: "d9bcfa429377b7a6a999fac40ce07ebfd764a593af4fa97eb6aee7830e5eca73"
related: []
---

## What happens

The Seele bridge pays out deposits only when validators holding over the power threshold sign with ECDSA. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. No USDT batch has paid out since block 17,100,000; the owner can also withdraw any token alone.

## Evidence

- [verifySig](https://etherscan.io/address/0xa626ca81567c741242d159d22617f5546cafbd4b#code) compares each validator with the address ecrecover returns; updateValset installs a new set the current one signs.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running SeeleBridge (a Gravity bridge fork). checkValidatorSignatures (lines 1702-1748) calls verifySig for every supplied validator with v != 0; verifySig (lines 1659-1670) requires the validator address to equal ecrecover of the prefixed hash, and the summed power must exceed state_powerThreshold (50 at the block). submitBatch and submitLogicCall pay out tokens only after this check; updateValset uses it to approve a new validator set. The set is stored only as a checkpoint hash (state_lastValsetCheckpoint); updateValset (lines 1755-1835) replaces it when the current set signs, and the owner can also replace it at any time by calling the second initialize (lines 1586-1640, onlyOwner, no initializer guard). The owner is an EOA (nonce 464) and can withdraw any token directly (line 2221). The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: verifySig compares the ecrecover result only (line 1669).
- Ruled out: a dead owner: owner() is an EOA with nonce 464 at the block, so initialize and withdraw remain callable.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: a gas finding: ecrecover is called through Solidity with all gas, no constant.

### Questions

- Which addresses make up the current validator set (valset nonce 1)? Only the ValsetUpdatedEvent logs show it; recoveries up to block 17.1M returned 0xe5c23f10…, 0xbbb56c60… and the owner 0x86601ae7….

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
