---
id: casinoproxy-1d1ff336-entry-by-own-signature-only
format: 2
title: Edgeless Casino players whose accounts take real code cannot play
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the authorized sender sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  name: casinoProxy
  project: edgeless
  code: verified
  code_url: https://etherscan.io/address/0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell players, if the casino reopens, to finish play and withdraw directly before their accounts take real
  code.
evidence_level: source
checks:
- id: wf-gate
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 243
  has: function withdrawFor(address receiver, uint amount, uint8 v, bytes32 r, bytes32 s) public onlyAuthorized
    keepAlive{
  says: withdrawFor can be called only by an authorized address
  for:
  - evidence-1
  - what
  - justification

- id: wf-recover
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 245
  has: var player = ecrecover(keccak256(receiver, amount, count[receiver]), v, r, s);
  says: withdrawFor takes the player from the ECDSA signature, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: wf-debit
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 247
  - 250
  has: balanceOf[player] = safeSub(balanceOf[player], value);
  says: withdrawFor debits the recovered address's balance and then pays the receiver in EDG
  for:
  - evidence-1
  - what
  - justification

- id: auth-gate
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 187
  - 190
  has: require(authorized[msg.sender]);
  says: onlyAuthorized refuses every sender that is not on the authorized list
  for:
  - evidence-1
  - justification
  - what
- id: auth-set
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 268
  - 270
  has: function authorize(address addr) public onlyOwner{
  says: the owner alone adds an address to the authorized list
  for:
  - what
- id: move-gate
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 320
  has: function move(uint8 game, bytes data, uint8 v, bytes32 r, bytes32 s) public onlyAuthorized isAlive{
  says: move can be called only by an authorized address, and only while the contract is not closing
  for:
  - evidence-3
  - justification
  - what
- id: move-recover
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 322
  - 325
  has: assert(checkAddress(player, data));
  says: move recovers the player with ecrecover and stops unless that address is the one named in the signed data
  for:
  - action
  - justification
  - what
- id: move-ecrecover
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 322
  has: var player = ecrecover(keccak256(data), v, r, s);
  says: the player of a move is the address ecrecover returns
  for:
  - what
- id: sub
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 37
  - 40
  has: assert(b <= a);
  says: safeSub reverts when the balance is smaller than the amount
  for:
  - what
- id: request
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 100
  - 102
  has: withdrawAfter[msg.sender] = now + 7 minutes;
  says: a player requests a withdrawal by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 116
  - 124
  has: assert(edg.transfer(msg.sender, amount));
  says: withdraw debits the caller's own balance and pays the caller in EDG, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-gate
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 85
  has: function deposit(address receiver, uint numTokens, bool chargeGas) public isAlive{
  says: deposits run only while the contract is not closing
  for:
  - evidence-3
  - what
- id: alive
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 161
  - 164
  has: require(closeAt == 0);
  says: isAlive refuses deposits and moves while closeAt is set
  for:
  - evidence-3
  - what
- id: open-src
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 154
  - 156
  has: function open() onlyOwner public{
  says: the owner can clear closeAt, which lets deposits and moves run again
  for:
  - action
  - evidence-3
  - what
- id: casino-auth
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 286
  - 290
  has: require(player == playerAddress);
  says: 'authorizeCasino has no sender check: the player can send its own signature'
  for:
  - notes
- id: casino-deauth
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  lines:
  - 298
  - 303
  has: authorizedByUser[player][casinoAddress] = false;
  says: deauthorizeCasino has no sender check either
  for:
  - notes
- id: team
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 2
  has: Edgeless Casino Proxy Contract
  says: the verified source names the Edgeless Casino
  for:
  - project
- id: owner-authorized
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: authorized(address)(bool)
  args:
  - '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 'true'
  says: the owner's address is one of the authorized senders
  for:
  - notes
- id: close-at
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: closeAt()(uint256)
  args: []
  is: '1519207054'
  says: closeAt is set (21 February 2018), so deposits and moves are refused at the block
  for:
  - evidence-3
  - what
- id: player-balance
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: playerBalance()(uint256)
  args: []
  is: '3660'
  says: all players together are credited 0.366 EDG (4 virtual decimals), below the one whole EDG a withdrawal pays
    at least
  for:
  - what
- id: edg-held
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  is: '0'
  says: the contract holds no EDG
  for:
  - what
- id: edg-token
  storage: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  slot: '0x5'
  is: '0x00000000000000000000000008711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  says: the token this contract pays in is the EDG contract read here
  for:
  - what
- id: zero-balance
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: address zero has no balance here, so a failed recovery cannot pay one whole EDG or more
  for:
  - what
- id: gas-price
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: gasPrice()(uint256)
  args: []
  is: '0'
  says: the gas charge in EDG is zero at the block
  for:
  - notes
- id: game
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: casinoGames(uint256)(address)
  args:
  - '0'
  is: '0xfc44094c53832e8a3cea0e97600950c11f14fe5f'
  says: the game contract that moves are forwarded to
  for:
  - notes
- id: owner
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  fn: owner()(address)
  args: []
  is: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  says: the owner who can call open()
  for:
  - evidence-3
  - what
- id: open-sim
  call: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  data: '0xfcfff16f'
  from: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 0x
  says: open() called by the owner succeeds at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  min: 875
  says: the owner's key has sent transactions
  for:
  - notes
- id: owner-code
  code: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: empty
  says: the owner is a plain key account
  for:
  - notes
- id: game-gate
  source: '0xfc44094c53832e8a3cea0e97600950c11f14fe5f'
  file: blackjack.sol
  lines:
  - 87
  - 90
  has: require(authorized[msg.sender]);
  says: the game refuses callers that are not authorized
  for:
  - notes
- id: game-init
  source: '0xfc44094c53832e8a3cea0e97600950c11f14fe5f'
  file: blackjack.sol
  line: 135
  has: onlyAuthorized
  says: a game starts only by an authorized caller
  for:
  - justification
- id: game-stand
  source: '0xfc44094c53832e8a3cea0e97600950c11f14fe5f'
  file: blackjack.sol
  line: 213
  has: onlyAuthorized
  says: a game is settled only by an authorized caller
  for:
  - notes
- id: game-player-refused
  call: '0xfc44094c53832e8a3cea0e97600950c11f14fe5f'
  fn: initGame(address,uint256,bytes32,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1000'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a player that is not authorized cannot start a game by calling the game contract itself
  for:
  - notes
- id: pay-line
  source: '0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc'
  file: casinoProxy.sol
  line: 250
  has: assert(edg.transfer(receiver, amount));
  says: withdrawFor pays the player's named receiver, not the authorized sender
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
- who: r-1d1ff336, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: it should be PQ-21, not PQ-19: a move has no direct call here or in the game contract;
    only the withdrawal does; title: it names the withdrawal, which stays open directly, and not the loss that has
    no other way: these players can no longer play; justification: it rests on the direct withdrawal and leaves
    out that only authorized senders can submit a move and that no direct way to play exists (the card was edited
    after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Edgeless Casino''s proxy: the player signs moves and relayed withdrawals, and only an address the
    owner authorized can send them; a player whose account takes real code can''t play, and still withdraws directly
    without a signature. INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the census said third-party.
    Dormant: closing since February 2018, and the owner can reopen it. The refuter objected that PQ-21 fits, as
    on the two filed siblings, because no direct call replaces a move; the reader moved it from PQ-19 and rewrote
    the title and justification.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Edgeless Casino's proxy: the player signs moves and relayed withdrawals, and only an address the owner authorized can send them; a player whose account"
  claims: "dc09e6ecb657d77bdf8846e93faf8dc6ddce1ccd67c36254aeb9be2c6376edc9"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the authorized sender sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "3d89c49791025d2dabc1ff368824db0985018f7557a89648a71ac789f60f4043"
related: []
---

## What happens

Authorized senders pay out players or relay their moves on the player's ECDSA signature. The authorized sender earns nothing, so a player whose account takes real code cannot vouch. Direct withdrawal needs no signature; the casino is dormant and holds no EDG.

## Evidence

- [withdrawFor](https://etherscan.io/address/0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc#code) debits the address recovered from the signature; only authorized senders can call it.
- [withdraw](https://etherscan.io/address/0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc#code) pays the caller its own balance without a signature, 7 minutes after its request.
- [closeAt](https://etherscan.io/address/0x1d1ff336189f16fcb5aea6f00398c06bec5fd0cc#readContract) is set to 21 February 2018, which stops deposits and moves until the owner calls open().

## Reviewer notes

### Mechanism

withdrawFor (lines 243-252) is onlyAuthorized. It recovers the player from (receiver, amount, count[receiver]), compares it with nothing, and debits balanceOf[player] with safeSub before it sends EDG to the receiver. When a player's account has real code the recovery is empty, the player becomes address zero, whose balance is 0, and safeSub reverts for any amount of one EDG or more. move (lines 320-326) is onlyAuthorized and isAlive; it recovers the player from the signed data and asserts that it is the address in that data (checkAddress, lines 333-345), so an empty recovery reverts. An authorized sender sends the call and earns nothing (withdrawFor pays the player's receiver and move forwards the player's call (checks wf-gate, wf-debit, pay-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. The direct way out is requestWithdrawal, then withdraw (lines 100-124), from the player's own address. State at the block: closeAt is 1519207054, so isAlive refuses deposit and move. withdrawFor and withdraw have keepAlive, not isAlive, but playerBalance is 3660 (0.366 EDG) and the contract holds 0 EDG, so neither can pay one whole EDG. The owner, a key account with nonce 875, can call open() and restart deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for players with real code: withdrawFor and move use only ecrecover (lines 245 and 322).
- Ruled out: a player sending the signed call itself: withdrawFor and move are onlyAuthorized (lines 187-190), and only the owner adds an address (lines 268-270); the owner is authorized at the block.
- Ruled out: a full replacement: the direct withdrawal waits 7 minutes and pays only the caller, while withdrawFor pays any receiver the player signs for.
- Ruled out: a direct way to play: this contract has none, and the game contract 0xfc44094c starts and settles games only for authorized callers (blackjack.sol lines 87-90, 135, 213); a player's own initGame call reverts at the block.
- Stays no-vouch: the sender is a set party that earns nothing.
- Ruled out: a path closed for good: open() called by the owner succeeds at the block, and the owner has a live key account.
- Ruled out: a retired copy: nothing read here names a replacement that took over this address's role; the owner reopens this same address with one call.
- Ruled out: a signature relied on earlier and checked later: withdrawFor checks the signature in the call that pays.
- Ruled out: a fixed gas amount: ecrecover is the language's built-in call, with no gas amount set in the source.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
