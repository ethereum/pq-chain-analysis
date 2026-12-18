---
id: karma-8309dd14-signed-shortcut-lost
format: 2
title: Karma self-registration stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only self-registration by owner signature stops; the owner, also moderator, can still create the
  same accounts directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  name: Karma
  code: verified
  code_url: https://etherscan.io/address/0x8309dd14df991b8f26954b3a2c0d03aad6cc0547#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
value:
  usd: 180
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, create users with createUser, or transfer ownership to a key
  that keeps signing.
evidence_level: source
checks:
- id: sig
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  line: 238
  has: require(recover(keccak256(msg.sender, _username, _endowment), _sig) == owner);
  says: register accepts only a signature that recovers to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  line: 361
  has: return ecrecover(hash, v, r, s);
  says: recover uses ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: register-new
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  line: 239
  has: newUser(msg.sender, _username, _endowment);
  says: register creates the caller's account with the signed username and endowment
  for:
  - what
- id: create
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  lines:
  - 211
  - 213
  has: newUser(_addr, _username, _amount);
  says: createUser lets the moderator create the same account through the same newUser, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  lines:
  - 54
  - 58
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
- id: owner
  call: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  fn: owner()(address)
  is: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  says: the owner whose signature register checks
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mod
  call: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  fn: moderator()(address)
  is: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  says: the moderator who can call createUser is the owner itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  is: empty
  says: the owner account has no code today
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xa2ad299d848a5cbd660725912c7d13835ebd708c'
  is: 9
  says: the owner key has sent transactions, so it is a live key
  for:
  - evidence-2
- id: split
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  lines:
  - 185
  - 187
  has: uint256 ownerRake = (this.balance-unclaimedDividend) * ownerCut / 10000;
  says: each period the balance is split between the owner's cut and the users' dividend pool
  for:
  - whose
- id: payout
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  line: 249
  has: msg.sender.transfer(dividend);
  says: users withdraw their dividend share
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH
  for:
  - whose
- id: c-restart
  source: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  file: Karma.sol
  line: 181
  has: require(now >= epoch + 28 days);
  says: the owner can start a new period any time after 28 days
  for:
  - what
- id: c-epoch
  storage: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  slot: '0x7'
  is: '0x000000000000000000000000000000000000000000000000000000005a9b82a9'
  says: the current period started at 1520140969 (2018-03-04)
  for:
  - what
- id: c-period
  call: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  fn: currentPeriod()(uint16)
  is: 2
  says: only one new period was ever started
  for:
  - what
- id: c-newusers
  call: '0x8309dd14df991b8f26954b3a2c0d03aad6cc0547'
  fn: newUsers()(uint64)
  is: 0
  says: no user was created since the current period began
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8309dd14, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the contract has been idle since 2018-03-04 (no new period, no new user since; 0 calls
    in 90 days) and a live owner could restart it; the card should say it is dormant (the card was edited after
    this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Karma (verified): register accepts only an owner-signed username and endowment, recovered by bare
    ecrecover (no ERC-1271); the owner, also moderator, can create the same account directly with createUser. PQ-19,
    INFORMATIONAL. The refuter''s objection was accepted: the card now says the contract is dormant since 2018-03-04
    (epoch, period 2, no new users) and the live owner could start a new period, with the refuter''s checks added;
    What happens shortened to fit.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Karma (verified): register accepts only an owner-signed username and endowment, recovered by bare ecrecover (no ERC-1271); the owner, also moderator, can create the same account directly with creat..."
  claims: "c9378255fc5effc2769bcce0e706d0dbfbd9f17075e4ba4a0bb9153bad47686d"
related: []
---

## What happens

Karma lets a user register itself with an owner-signed username and endowment; the owner, also moderator, can create the account directly. If the owner's account takes real code, its signatures stop counting. Dormant since 2018-03-04; the live owner could start a new period.

## Evidence

- [register](https://etherscan.io/address/0x8309dd14df991b8f26954b3a2c0d03aad6cc0547#code) needs the owner's ECDSA signature; createUser lets the moderator open the same account without one.
- The [owner and the moderator](https://etherscan.io/address/0xa2ad299d848a5cbd660725912c7d13835ebd708c) are the same account, which has no real code.

## Reviewer notes

### Mechanism

register (lines 237-240) hashes keccak256(msg.sender, username, endowment), recovers the signer with ecrecover (recover, lines 335-363) and requires it to equal the stored owner, then calls newUser(msg.sender, ...). createUser (lines 211-213), restricted to the moderator, calls the same newUser with any address, username and amount, so it opens the same account with no signature. At the block owner and moderator are both 0xa2ad...708c, an account without code (nonce 9). The owner can replace itself with transferOwnership (lines 54-58) and the moderator with setMod (lines 174-176). newUser (lines 319-332) only requires a free username and a new address; register has no pause, window or cap. Nothing is locked: withdraw (lines 243-251) and transfer take no signature. The contract holds 0.1 ETH; dividendPool is 0, so newPeriod would split it between the owner's cut (ownerCut 3000, 30%) and the 7 users' dividend.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: recover (lines 335-363) calls only ecrecover.
- Ruled out: a closed or paused path: register (lines 237-240) has no flag, phase or window; newUser (lines 319-332) only checks a free username and a new address.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (plain ecrecover, line 361), and no signature is checked again later; the dossier lists no replays.
- Ruled out: a direct path that does not exist: createUser (lines 211-213) calls the same newUser as register, and the moderator at the block is the owner itself.
- Ruled out: other copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
