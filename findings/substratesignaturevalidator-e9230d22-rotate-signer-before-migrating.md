---
id: substratesignaturevalidator-e9230d22-rotate-signer-before-migrating
format: 2
title: SXT unstakes stop if an attestor's account takes real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an attestor's account takes real code; the owner Safe can replace the attestors first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  name: SubstrateSignatureValidator
  code: verified
  code_url: https://etherscan.io/address/0xe9230d22ccff84362fa1a11e5989314a5df04a9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a516b54421158a3d14133d57a8924d324975fac'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace any attestor with updateAttestorsAndThreshold before that attestor's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  file: src/SubstrateSignatureValidator.sol
  line: 93
  has: address recoveredAddress = ecrecover(message, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and matched against the attestor list
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  file: src/SubstrateSignatureValidator.sol
  line: 104
  has: if (validSignaturesCount == _threshold) return true;
  says: the message is valid once the matched attestors reach the threshold
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  file: src/SubstrateSignatureValidator.sol
  lines:
  - 73
  - 76
  has: function updateAttestorsAndThreshold(address[] calldata attestors, uint16 threshold) external onlyOwner {
  says: the owner replaces the attestors and the threshold
  for:
  - action
  - evidence-3
  - justification
  - what
- id: attestors
  call: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  fn: getAttestors()(address[])
  is:
  - '0x14D3593c6AeE566b161f434e52A6e211787b2Acc'
  - '0x349b729d1cEeAAe54fAB5655F621750Be6FadB49'
  - '0xd347bfE3e75930c1253eF5D877FF6A5cee90D919'
  says: three attestors are stored
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  fn: getThreshold()(uint16)
  is: 3
  says: all three attestors must sign
  for:
  - evidence-1
  - what
- id: owner
  call: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  fn: owner()(address)
  is: '0x8a516b54421158a3d14133d57a8924d324975fac'
  says: the Safe that can replace the attestors
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x8a516b54421158a3d14133d57a8924d324975fac'
  fn: getThreshold()(uint256)
  is: 5
  says: the owner Safe needs 5 owner approvals
  for:
  - evidence-3
- id: safe-owners
  call: '0x8a516b54421158a3d14133d57a8924d324975fac'
  fn: getOwners()(address[])
  is:
  - '0x73948389cb7D693bc47B80dA2b21AFb4bDb951b3'
  - '0xC0fCF35Eb9683E60079B25c652293C65b0A9F728'
  - '0x0E96AC4faBd314410Ff1d9d2264Deb13D768cE40'
  - '0x131A72D679e00b02C2e29A7a058F53387C1502Be'
  - '0xba362D36eCbD77340853946c58fF338A91442Ce7'
  - '0x89B375d6bbfC9390C4632371caD206068738E634'
  - '0x8a77B28561aFDfc2Fdf26e5Ea8fE491e749d7aBD'
  says: the owner Safe has 7 owners
  for:
  - evidence-3
- id: uses
  call: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  fn: SUBSTRATE_SIGNATURE_VALIDATOR_ADDRESS()(address)
  is: '0xe9230d22ccff84362fa1a11e5989314a5df04a9f'
  says: Staking checks unstake signatures through this address
  for:
  - evidence-2
  - what
- id: immutable
  source: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  file: src/Staking.sol
  line: 56
  has: address public immutable SUBSTRATE_SIGNATURE_VALIDATOR_ADDRESS;
  says: Staking cannot switch to another validator
  for:
  - evidence-2
- id: validate-call
  source: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  file: src/Staking.sol
  line: 197
  has: ISubstrateSignatureValidator(SUBSTRATE_SIGNATURE_VALIDATOR_ADDRESS).validateMessage(messageHash, r, s, v);
  says: an unstake fulfillment is checked by this validator
  for:
  - evidence-2
  - what
- id: payout
  source: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  file: src/Staking.sol
  line: 225
  has: IStakingPool(STAKING_POOL_ADDRESS).withdraw(staker, amount);
  says: a fulfilled unstake pays the staker's tokens from the pool
  for:
  - evidence-2
  - what
  - whose
- id: stake-in
  source: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  file: src/Staking.sol
  line: 130
  has: IERC20(TOKEN_ADDRESS).safeTransferFrom(msg.sender, STAKING_POOL_ADDRESS, amount);
  says: stakers' own tokens go into the pool
  for:
  - whose
- id: token
  call: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  fn: TOKEN_ADDRESS()(address)
  is: '0xe6bfd33f52d82ccb5b37e16d3dd81f9ffdabb195'
  says: the staked token
  for:
  - what
- id: symbol
  call: '0xe6bfd33f52d82ccb5b37e16d3dd81f9ffdabb195'
  fn: symbol()(string)
  is: SXT
  says: the staked token is SXT
  for:
  - what
- id: pool-balance
  call: '0xe6bfd33f52d82ccb5b37e16d3dd81f9ffdabb195'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76589f5cb9da870ff6fca4c1c16733c58c3af223'
  is: '147801280596373311665122262'
  says: the staking pool holds about 147.8 million SXT
  for:
  - evidence-2
- id: paused
  call: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  fn: paused()(bool)
  is: false
  says: Staking is not paused
  for:
  - what
- id: no-pause
  selector: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  fn: pause()
  absent: true
  says: Staking has no function that pauses it again
  for:
  - what
- id: listed
  call: '0x76589f5cb9da870ff6fca4c1c16733c58c3af223'
  fn: _stakingContracts(address)(bool)
  args:
  - '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  is: true
  says: the pool still pays out for Staking
  for:
  - what
- id: last-use
  tx: '0xd7bc827ddf12e50c225fe2e738c7a4300ee13f7faf69605717fa4516045bbb67'
  to: '0x93d176dd54ff38b08f33b4fc62573ec80f1da185'
  ok: true
  says: an unstake fulfillment succeeded on 2026-11-14
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e9230d22, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SXT attestor validator fixed in SXT Staking 0x93d176dd''s code: unstake payouts need ECDSA signatures
    from all three stored attestors (threshold 3), with no ERC-1271 path; the owner Safe 0x8a516b54 (5 of 7) replaces
    them with updateAttestorsAndThreshold. Confirmed INFORMATIONAL PQ-17, live: Staking unpaused, an unstake payout
    on 2026-11-14. whose users: stakers'' SXT goes into the pool, which holds 147,801,280.6 SXT. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMessage (SubstrateSignatureValidator.sol:93,104) needs 3 of 3 stored attestors; owner Safe rotates via line 73; path live: unpaused, pool lists Staking, fulfill tx succeeded"
  claims: "650ea18cee9eddb8577ba1fecef9fbe68ec935ca4bc3b08796b9d9db93f7ad2c"
related: []
---

## What happens

SXT Staking pays out an unstake when all three attestors sign it with ECDSA, checked here. Live: Staking is unpaused and the pool lists it. If an attestor's account takes real code, unstakes stop until the owner Safe replaces the attestors; an EIP-7702 delegation keeps working.

## Evidence

- [validateMessage](https://etherscan.io/address/0xe9230d22ccff84362fa1a11e5989314a5df04a9f#code) recovers each signature with ecrecover and needs 3 matches among the 3 stored attestors.
- [Staking](https://etherscan.io/address/0x93d176dd54ff38b08f33b4fc62573ec80f1da185#code) holds this validator as a fixed address and pays unstakes from a pool that holds about 147.8 million SXT.
- The [owner Safe](https://etherscan.io/address/0x8a516b54421158a3d14133d57a8924d324975fac), 5 of 7 owners, can replace the attestors with updateAttestorsAndThreshold.

## Reviewer notes

### Mechanism

Staking.sxtFulfillUnstake (Staking.sol 201-226) requires the staker to be in UnstakeClaimed, a newer sxtBlockNumber, and validateMessage on the immutable SUBSTRATE_SIGNATURE_VALIDATOR_ADDRESS (line 197), then calls StakingPool.withdraw(staker, amount) (line 225), which pays only listed staking contracts (StakingPool.sol 45, 67). validateMessage (SubstrateSignatureValidator.sol 79-108) recovers each (v, r, s) with ecrecover, walks the sorted attestor list and returns true once the count equals the threshold. At block 26,438,999 the attestors are 0x14d3...2acc, 0x349b...db49 and 0xd347...d919 (accounts without code, nonce 0, so they sign off chain), the threshold is 3, and the owner is Safe 1.4.1 0x8a516b54 with threshold 5 of 7 owners. updateAttestorsAndThreshold (line 73, onlyOwner) replaces the set. Under EIP-8151 an attestor whose account takes real code no longer recovers, so with threshold 3 of 3 no unstake can be fulfilled until the Safe rotates it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: validateMessage has none (lines 79-108), and selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: a dormant path: Staking.paused() is false, it has no pause() function (only unpauseUnstaking), the pool still lists it, and an Unstaked payout succeeded on 2026-11-14 (tx 0xd7bc827d).
- Ruled out: a closed path: guards with setters remain, all held by Safe 0x8a516b54: the attestor set (updateAttestorsAndThreshold) and the pool's list (removeStakingContract, addStakingContract, which could also add another payout path).
- Ruled out: the retired copy 0xb94d2df4 runs the same code but is not used by Staking; it was removed as unused.
- Ruled out: a gas fault here: ecrecover is a plain Solidity call that forwards all gas; the failing transaction 0x648432e1 at its sender's gas limit is a separate row on Staking 0x93d176dd.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
