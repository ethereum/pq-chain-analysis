---
id: casinoproxy-23a3db04-entry-by-own-signature-only
format: 2
title: Edgeless casino players whose accounts take real code can no longer play
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the authorized operator sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  name: casinoProxy
  project: edgeless
  code: verified
  code_url: https://etherscan.io/address/0x23a3db04432123ccdf6ef4459684329cc7c0b022#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell players to play out their balance before moving their accounts to real code; direct withdrawal keeps
  working.
evidence_level: source
checks:
- id: move-auth
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  line: 281
  has: function move(uint8 game, uint value, bytes data, uint8 v, bytes32 r, bytes32 s) public onlyAuthorized isAlive
    {
  says: move is callable only by an authorized operator and only while the contract is alive
  for:
  - evidence-1
  - justification
  - what
- id: auth-gate
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 183
  - 186
  has: require(authorized[msg.sender]);
  says: onlyAuthorized lets only addresses the owner authorized send the move
  for:
  - what
  - justification

- id: move-sig
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  line: 284
  has: var player = ecrecover(keccak256(data), v, r, s);
  says: the player is the address recovered from the signed move
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move-debit
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 286
  - 289
  has: balanceOf[player] = safeSub(balanceOf[player], value);
  says: the recovered player's balance pays the stake, then the game call runs
  for:
  - evidence-1
  - what
  - justification

- id: withdraw-req
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 100
  - 102
  has: withdrawAfter[msg.sender] = now + 7 minutes;
  says: a player requests a withdrawal by a direct call
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 116
  - 124
  has: assert(edg.transfer(msg.sender, amount));
  says: withdraw pays the caller its own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isalive
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  line: 162
  has: require(closeAt == 0);
  says: move and deposit run only while closeAt is zero
  for:
  - evidence-3
  - what
- id: bankroll-req
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  line: 283
  has: require(safeMul(bankroll(), 10000) > value * 8);
  says: a move needs a bankroll above its stake
  for:
  - evidence-3
- id: open
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 154
  - 156
  has: function open() onlyOwner public {
  says: the owner can clear closeAt and reopen play
  for:
  - evidence-3
- id: team
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  line: 2
  has: Edgeless Casino Proxy Contract
  says: the verified source names the Edgeless Casino
  for:
  - project
- id: closeat
  call: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  fn: closeAt()(uint256)
  args: []
  is: '1519207382'
  says: closeAt is set (2018-02-21), so the contract is closing and move is refused
  for:
  - evidence-3
  - what
- id: bankroll
  call: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  fn: bankroll()(uint256)
  args: []
  is: '0'
  says: the casino's own bankroll is empty
  for:
  - evidence-3
  - whose
- id: player-balance
  call: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  fn: playerBalance()(uint256)
  args: []
  is: '8406650'
  says: players are owed 840.665 EDG (4 virtual decimals)
  for:
  - whose
- id: edg-held
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  is: '840'
  says: the contract holds 840 EDG, all owed to players
  for:
  - whose
- id: owner
  call: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  fn: owner()(address)
  args: []
  is: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  says: the owner who can call open()
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  min: 875
  says: the owner key has sent transactions
  for:
  - evidence-3
- id: owner-code
  code: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: empty
  says: the owner is a plain key account
  for:
  - evidence-3
- id: move-line
  source: '0x23a3db04432123ccdf6ef4459684329cc7c0b022'
  file: casinoProxy.sol
  lines:
  - 281
  - 290
  has: casinoGames[game].call(data)
  says: move debits the player's balance and calls the game, paying the sender nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23a3db04, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: with bankroll() at 0, line 283 reverts every move even after open(); it should say
    a move reverts until the owner calls open() and the bankroll is refilled (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Edgeless casino proxy: a player plays only through an authorized operator that submits the player''s
    ECDSA signature (check auth-gate, lines 183-186); a player withdraws its balance directly with no signature;
    840 EDG held against 840.665 owed. Play is dormant (closeAt 2018-02-21, bankroll 0) but reopenable by the live
    owner. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC
    on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner
    rules (#3673). Corrected after the refuter: evidence-3 now says a move reverts until the owner calls open()
    and the bankroll is refilled (line 283, bankroll() = 0).'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Edgeless casino proxy: a player plays only through an authorized operator that submits the player's ECDSA signature (check auth-gate, lines 183-186); a player withdraws its balance directly with no signature; 840 EDG held against 840.665 owed. Play is dormant (closeAt 2018-02-21, bankroll 0) but reopenable by the live owner. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the refuter: evidence-3 now says a move reverts until the owner calls open() and the bankroll is refilled (line 283, bankroll() = 0)."
  claims: "b25ac79bda3ca07c1358c39a937a2ba9727664dd116949a826868fbbc725b07a"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the authorized operator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "92b373b9e8031d39ac3d9927ed07a7592d8f5fed335e4003f4d8f2197a76a16e"
related: []
---

## What happens

The operator plays for a player from its balance here, on the player's ECDSA signature. The authorized operator sends the move and earns nothing, so a player with real code cannot vouch. Play is closed since 2018; a direct withdrawal still pays balances out.

## Evidence

- [move](https://etherscan.io/address/0x23a3db04432123ccdf6ef4459684329cc7c0b022#code) recovers the player from the signed move and debits that player's balance; only an authorized operator calls it.
- [withdraw](https://etherscan.io/address/0x23a3db04432123ccdf6ef4459684329cc7c0b022#code) pays a player its own balance on a direct call, 7 minutes after its request, with no signature.
- [The contract](https://etherscan.io/address/0x23a3db04432123ccdf6ef4459684329cc7c0b022#readContract) is closing, bankroll 0: a move reverts until the owner calls open() and the bankroll is refilled.

## Reviewer notes

### Mechanism

move (lines 281-290) is onlyAuthorized and isAlive. It recovers player = ecrecover(keccak256(data), v, r, s), requires no pending withdrawal for that player, debits balanceOf[player] by the stake plus a gas fee with safeSub, and forwards data to the game contract. Under EIP-8151 a player with real code recovers to zero; balanceOf of address zero is 0 at the block, so safeSub fails and the move reverts. Nothing is compared with the recovered address: it becomes the player whose balance pays. The player's balance leaves without a signature by requestWithdrawal then withdraw (lines 100-124), from its own address. At the block closeAt is 1519207382 (2018-02-21), so isAlive (line 162) refuses move and deposit; bankroll() is 0 and line 283 requires bankroll*10000 > value*8, which also refuses every move. open() (lines 154-156) clears closeAt; the owner is an EOA with nonce 875. The contract holds 840 EDG against playerBalance 8406650 (840.665 EDG at 4 decimals), all of it players' balances. An authorized operator sends the call and earns nothing (move debits the player's balance and calls the game, paying the sender nothing (checks auth-gate, move-debit, move-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to play from this balance: move is onlyAuthorized and the player is only the recovered address (lines 281-287); no function plays for msg.sender.
- Ruled out: funds locked: withdraw pays msg.sender by an EDG transfer with no signature (lines 116-124), and withdraw has keepAlive, not isAlive, so it works while the contract is closing.
- Ruled out: withdrawFor (lines 228-237) is a signed shortcut for the same withdrawal; a migrated player keeps the direct withdraw, so it adds no lock.
- Ruled out: an empty recovery debiting address zero: balanceOf(address(0)) is 0 at the block, so such a move reverts.
- Ruled out: path closed for good: the owner EOA (nonce 875, no code) can call open(), and anyone can refill the bankroll by sending EDG, so play can restart.
- Stays no-vouch: the sender is a set party that earns nothing.
- Ruled out: close(): with players' balances on the contract it waits 30 days after closeAt and then selfdestructs to the owner; under EIP-6780 that moves only ETH (0 held), not the EDG.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
