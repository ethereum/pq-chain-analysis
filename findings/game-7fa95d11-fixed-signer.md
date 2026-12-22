---
id: game-7fa95d11-fixed-signer
format: 2
title: Reward vault stops paying players if its fixed verifier key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; players then cannot claim and cannot make
  that key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0a5b0e232d47541eb503bc862a9db2672b8fba24'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the verifier key free of real code until claims close on 2027-10-12; it is immutable and cannot be
  replaced.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  line: 35
  has: if(ECDSA.recover(hash,signature)!=signer) revert InvalidReward();
  says: claimReward reverts unless the voucher recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  line: 16
  has: address public immutable signer;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  line: 29
  has: signer=signer_;
  says: the constructor sets the signer, the only place it is written
  for:
  - action
  - evidence-2
  - what
- id: player
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  line: 33
  has: if(msg.sender!=player
  says: only the player named in the voucher can send the claim
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  line: 37
  has: token.safeTransfer(player,amount);
  says: a valid claim pays the launch token to the player
  for:
  - evidence-1
  - what
- id: expired
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/ArcadeRewardVault.sol
  lines:
  - 42
  - 43
  has: if(msg.sender!=owner||block.timestamp<=closesAt) revert InvalidReward();
  says: the owner can take the remaining tokens only after closesAt
  for:
  - evidence-3
- id: oz-zero
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty answer from ecrecover is an error, never a match
  for:
  - what
- id: signer
  call: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  fn: signer()(address)
  is: '0x345b9e44dc9ea841ea589fb7e0907139fa687a20'
  says: the verifier key the vault trusts
  for:
  - evidence-2
- id: signer-code
  code: '0x345b9e44dc9ea841ea589fb7e0907139fa687a20'
  is: empty
  says: the verifier's account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x345b9e44dc9ea841ea589fb7e0907139fa687a20'
  is: 0
  says: the verifier's account has sent no transactions
  for:
  - evidence-2
- id: token
  call: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  fn: token()(address)
  is: '0x0692a2313f31852b041dd733d89126a714a6fcd1'
  says: the launch token the vault pays
  for:
  - evidence-3
- id: bal
  call: '0x0692a2313f31852b041dd733d89126a714a6fcd1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  is: 9939000000000000000000
  says: the vault holds 9,939e18 raw units of the launch token, 9,939 tokens at 1e18 raw units each
  for:
  - evidence-3
- id: closes
  call: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  fn: closesAt()(uint64)
  is: 1823363459
  says: claims close at 1,823,363,459, 2027-10-12 17:50:59 UTC
  for:
  - action
  - evidence-3
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1,794,969,479, before closesAt
  for:
  - evidence-3
- id: owner
  call: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  fn: owner()(address)
  is: '0x0a5b0e232d47541eb503bc862a9db2672b8fba24'
  says: the owner who can take back unused tokens after closesAt
  for:
  - evidence-3
- id: unit
  source: '0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c'
  file: src/Game.sol
  line: 9
  has: one LOOT token (1e18 raw units) per verified point
  says: one launch token is 1e18 raw units
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fa95d11, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but this notice must say what to do first; it should say: keep the verifier key
    free of real code until claims close on 2027-10-12, since it cannot be replaced (the card was edited after this
    answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reward vault pays players launch tokens for vouchers that recover to an immutable verifier set once
    in the constructor; only the named player sends the claim; the owner can take back unused tokens only after
    closesAt (2027-10-12). PQ-17 INFORMATIONAL funds-locked notice, unfixed third-party: players cannot make the
    key vouch (2026-12-19 rulings). Reader correction per the refuter: the empty action now says to keep the verifier
    key free of real code until claims close, since it cannot be replaced; the author''s question about the key
    holder no longer blocks the action and is replaced by the open question of whose the 9,939 tokens are (whose
    left empty). Candidate on that question.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable signer set in the constructor, player-only claim, ECDSA-only recover, closesAt and balance as read."
  claims: "310c9b40abd7d0ad0af0b7ab15d8a354eb33b976944d2812e1e2b5c2fbcd8c77"
related: []
---

## What happens

This vault pays players launch tokens for vouchers signed by one verifier key, fixed at deployment with no way to replace it. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. Players send their own claims and cannot make the key vouch.

## Evidence

- [claimReward](https://etherscan.io/address/0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c#code) pays the calling player only when the voucher recovers to the immutable signer.
- The [verifier](https://etherscan.io/address/0x345b9e44dc9ea841ea589fb7e0907139fa687a20) has no code and has sent no transactions; only the constructor sets it.
- It holds [9,939 launch tokens](https://etherscan.io/token/0x0692a2313f31852b041dd733d89126a714a6fcd1?a=0x7fa95d111b4cbb5685ead11dee2ecf8a8634fd2c); claims stay open until 2027-10-12, then the owner can take the rest back.

## Reviewer notes

### Mechanism

claimReward (ArcadeRewardVault.sol, lines 32-39) requires the caller to be the player named in the voucher, checks the session, rules hash, amount cap and deadline, hashes the voucher with EIP-712 and requires ECDSA.recover to equal the immutable signer (line 35). OpenZeppelin's recover calls ecrecover with all gas and reverts on a zero answer (ECDSA.sol lines 148-150, 173), so an empty answer never matches. On a match it marks the session claimed and transfers the launch token to the player. The signer is set once in the constructor (line 29) from Game's verifier argument; there is no setter, no proxy and no upgrade. The only other transfer is recoverExpired (lines 41-44): the owner takes the remaining balance after closesAt. If the verifier's account takes real code, every voucher fails until closesAt; the tokens stay in the vault and return to the owner after it. Players send the claims and cannot make the verifier's account vouch, so the amended text does not cover them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second signed path: claimReward recovers with ECDSA only (line 35) and the source has no other function that pays a player.
- Ruled out: a key that can be replaced: signer is immutable (line 16), set in the constructor (line 29); the code is not a proxy and has no upgrade.
- Ruled out: an empty answer counted as a match: OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol lines 149-150, 173), and the constructor refuses a zero signer (line 28).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas (ECDSA.sol line 148).
- Ruled out: a dormant or closed path: at block 26,438,999 the time is 1,794,969,479, before closesAt 1,823,363,459 (2027-10-12), and the vault holds 9,939e18 of its token.
- Ruled out: a voucher another party acted on (a rated finding): the vault takes no payment and no entry (comment, line 10; claimReward is not payable); the owner's rulings of 2026-12-19 treat users who submit a fixed key's vouchers as this notice with unfixed third-party.
- Ruled out: the verifier key already a contract or unset: it has no code and nonce 0 at the block, so it is presumed live.

### Questions

- Whose are the 9,939 launch tokens held: owed to players or the team's own budget? No check shows who funded them, so whose is left empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
