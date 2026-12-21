---
id: edgelesscasino-6ba29728-signature-rechecked
format: 2
title: Casino loses signed losses if a player's account takes real code
status: confirmed
severity: MEDIUM
justification: The casino relies on a player's signed state; real code at the player makes its loss uncollectable,
  with no update path.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  name: EdgelessCasino
  code: verified
  code_url: https://etherscan.io/address/0x6ba29728e955ff970c94d7ab0a4ff17c628f325a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Settle open channels at players' latest signed states before they migrate; deploy a replacement that checks
  real-code players via ERC-1271.
evidence_level: source
checks:
- id: batch-doc
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 453
  - 463
  has: updates several state channels at once. can be called by authorized wallets only. * 1. determines the player
    address from the signature. * 2. verifies if the signed game-count is higher than the last known game-count
    of this channel.
  says: updateBatch is for authorized wallets and takes the player from the signed game state
  for:
  - notes
- id: recover-batch
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 464
  - 478
  has: function updateBatch(int128[] winBalances, uint128[] gameCounts, uint8[] v, bytes32[] r, bytes32[] s, bool
    chargeGas) public onlyAuthorized{ require(winBalances.length == gameCounts.length); require(winBalances.length
    == v.length); require(winBalances.length == r.length); require(winBalances.length == s.length); require(winBalances.length
    <= 50); address player; uint gasCost = 0; if(chargeGas) gasCost = getGasCost(); gasPayback = safeAdd(gasPayback,
    safeMul(gasCost, winBalances.length)); for(uint8 i = 0; i < winBalances.length; i++){ player = ecrecover(keccak256(winBalances[i],
    gameCounts[i]), v[i], r[i], s[i]);
  says: updateBatch is onlyAuthorized and recovers each player from the signed state with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover-state
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 524
  - 529
  has: if (authorized[msg.sender])//casino is the sender -> player is the signer return ecrecover(keccak256(winBalance,
    gameCount), v, r, s); else return msg.sender;
  says: determinePlayer recovers the player from the signed state when an authorized wallet calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: state-auth
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 492
  - 502
  has: address player = determinePlayer(winBalance, gameCount, v, r, s); uint gasCost = 0; if(player == msg.sender)//if
    the player closes the state channel himself, make sure the signer is a casino wallet require(authorized[ecrecover(keccak256(player,
    winBalance, gameCount), v, r, s)]);
  says: updateState takes the player from the signed state; the player's own call needs an authorized wallet's signature
  for:
  - evidence-1
  - what
- id: apply-state
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 510
  - 516
  has: State storage last = lastState[player]; require(gameCount > last.count); int difference = updatePlayerBalance(player,
    winBalance, last.winBalance, gasCost); lastState[player] = State(gameCount, winBalance);
  says: _updateState requires a higher game count and applies the balance change to the recovered player
  for:
  - evidence-1
  - what
- id: debit
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 539
  - 547
  has: difference = safeSub(winBalance, lastWinBalance); int outstanding = safeSub(difference, int(gasCost)); uint
    outs; if(outstanding < 0){ outs = uint256(outstanding * (-1)); playerBalance = safeSub(playerBalance, outs);
    balanceOf[player] = safeSub(balanceOf[player], outs);
  says: a losing state subtracts the loss from the recovered player's balance and the player total
  for:
  - action
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 548
  - 553
  has: outs = uint256(outstanding); assert(bankroll() * oneEDG > outs); playerBalance = safeAdd(playerBalance, outs);
    balanceOf[player] = safeAdd(balanceOf[player], outs);
  says: a winning state adds the win to the recovered player's balance and the player total
  for:
  - evidence-1
  - what
- id: safe-sub
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 12
  - 15
  has: function safeSub(uint a, uint b) pure internal returns(uint) { assert(b <= a); return a - b; }
  says: safeSub asserts the balance covers the amount, so a debit above it reverts
  for:
  - notes
- id: balance-zero
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address has no balance at the block
  for:
  - justification
  - what
- id: state-zero
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: lastState(address)(uint128,int128)
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  says: the zero address has no stored state at the block
  for:
  - justification
  - what
- id: authorized-zero
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: authorized(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not an authorized casino wallet
  for:
  - notes
- id: loss-reverts
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: updateState(int128,uint128,uint8,bytes32,bytes32,bool)()
  args:
  - -1
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - false
  from: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  reverts: true
  says: updateState from an authorized wallet with a signature that recovers no address and a loss reverts
  for:
  - what
- id: win-succeeds
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: updateState(int128,uint128,uint8,bytes32,bytes32,bool)()
  args:
  - 1
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - false
  from: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 0x
  says: the same call with a winning balance succeeds at the block
  for:
  - what
- id: owner
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: owner()(address)
  is: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  says: the owner at the block is 0x7ab5dfc486af477c19055d0e34ba0436b32c5e54
  for:
  - notes
- id: owner-authorized
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: authorized(address)(bool)
  args:
  - '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: true
  says: the owner is an authorized casino wallet at the block
  for:
  - action
  - what
- id: owner-live
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  min: 1
  says: the owner has sent at least one transaction by the block
  for:
  - what
- id: edg-token
  storage: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  slot: '0x2'
  is: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  says: the casino's token is EDG at 0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c
  for:
  - evidence-2
- id: edg-held
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  is: '726'
  says: the casino holds 726 EDG at the block
  for:
  - evidence-2
- id: one-edg
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  line: 170
  has: uint public constant oneEDG = 100000;
  says: 'balances are tracked with 5 decimals: oneEDG is 100000'
  for:
  - evidence-2
- id: player-balance
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: playerBalance()(uint256)
  is: '60221629'
  says: playerBalance is 60,221,629 in the contract's 5-decimal units
  for:
  - evidence-2
- id: bankroll
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: bankroll()(uint256)
  is: '85'
  says: the bankroll is 85 EDG at the block
  for:
  - evidence-2
- id: close-at
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: closeAt()(uint256)
  is: 0
  says: no close is in progress at the block
  for:
  - action
- id: waiting-time
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: waitingTime()(uint256)
  is: 86400
  says: a direct withdrawal waits 86,400 seconds after the player requests it
  for:
  - notes
- id: request-withdraw
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 283
  - 285
  has: function requestWithdrawal() public { withdrawAfter[msg.sender] = now + waitingTime; }
  says: a player requests a withdrawal first, setting its wait
  for:
  - notes
- id: withdraw-direct
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 299
  - 308
  has: require(amount <= maxWithdrawal); require(withdrawAfter[msg.sender] > 0 && now > withdrawAfter[msg.sender]);
    withdrawAfter[msg.sender] = 0; uint value = safeMul(amount, oneEDG); balanceOf[msg.sender] = safeSub(balanceOf[msg.sender],
    value); playerBalance = safeSub(playerBalance, value); assert(edg.transfer(msg.sender, amount));
  says: withdraw pays the caller its own balance after the wait and checks no signature
  for:
  - notes
- id: no-1271
  bytecode: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-upgrade
  selector: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - action
  - justification
  - upgradeable
- id: no-impl-slot
  storage: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - upgradeable
- id: close-sweep
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 70
  - 76
  has: function closeContract(uint playerBalance) internal{ if(closeAt == 0) closeAt = now + 30 days; if(closeAt
    < now || playerBalance == 0){ edg.transfer(owner, edg.balanceOf(address(this))); selfdestruct(owner); } }
  says: close starts a 30-day wait, then sends all EDG to the owner and selfdestructs
  for:
  - notes
- id: close-fn
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 422
  - 424
  has: function close() public onlyOwner { closeContract(playerBalance); }
  says: only the owner can call close
  for:
  - notes
- id: authorize-set
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 126
  - 136
  has: function authorize(address addr) public onlyOwner { authorized[addr] = true; } /** * deauthorize a address
    to call game functions and set configs. * @param addr the address to be deauthorized **/ function deauthorize(address
    addr) public onlyOwner { authorized[addr] = false; }
  says: only the owner can add or remove an authorized casino wallet
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bankroll-withdraw
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 315
  - 319
  has: function withdrawBankroll(address receiver, uint numTokens) public onlyAuthorized { require(numTokens <=
    bankroll()); require(allowedReceiver[receiver]); assert(edg.transfer(receiver, numTokens)); }
  says: only an authorized wallet can withdraw the bankroll, to an allowed receiver
  for:
  - evidence-2
- id: owner-allowed
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: allowedReceiver(address)(bool)
  args:
  - '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: true
  says: the owner is an allowed receiver, so the bankroll can be paid to it
  for:
  - evidence-2
- id: set-gas-price
  source: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  file: EdgelessCasino.sol
  lines:
  - 202
  - 205
  has: function setGasPrice(uint price) public onlyAuthorized { require(price < oneEDG/10); gasPrice = price; }
  says: the gas price setting only sets the gas charge, not the signature check
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  is: '0'
  says: the casino holds 0 ETH at the block
  for:
  - notes
- id: win-positive-succeeds
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: updateState(int128,uint128,uint8,bytes32,bytes32,bool)()
  args:
  - 7
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - false
  from: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 0x
  says: a positive win balance with the same no-address recovery succeeds at the block
  for:
  - notes
- id: owner-nonce-10m
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 875
  at: 10000000
  says: the owner's nonce was already 875 at block 10,000,000
  for:
  - what
- id: edg-6275881
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  is: '726'
  at: 6275881
  says: the casino's EDG balance was the same 726 at block 6,275,881
  for:
  - evidence-2
  - what
- id: playerbal-6275881
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: playerBalance()(uint256)
  is: '60221629'
  at: 6275881
  says: playerBalance was the same 60,221,629 at block 6,275,881
  for:
  - evidence-2
  - what
- id: gas-6275881
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: gasPayback()(uint256)
  is: '3896330'
  at: 6275881
  says: gasPayback was the same 3,896,330 at block 6,275,881
  for:
  - evidence-2
  - what
- id: gas-now
  call: '0x6ba29728e955ff970c94d7ab0a4ff17c628f325a'
  fn: gasPayback()(uint256)
  is: '3896330'
  says: gasPayback is 3,896,330 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ba29728, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / what-2 (state at the block): the card describes the casino settling states as if it
    were running and does not state the dormancy. The census''s last recovery is block 6,275,881; the EDG balance
    (726), playerBalance (60221629) and gasPayback (3896330) are unchanged from block 6,275,881 to block 26,438,999,
    and the owner''s nonce is 875 at block 10,000,000 and at the block; the owner is a live EOA and authorized,
    so a live owner could restart it. The card should state the path is dormant.;  (the card was edited after this
    answer)'
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: kept: EdgelessCasino (verified source, no proxy or upgrade): a player signs each game state off chain
    and an authorized casino wallet redeems it in updateState or updateBatch; determinePlayer returns ecrecover(keccak256(winBalance,
    gameCount), v, r, s); _updateState requires a higher gameCount and updatePlayerBalance debits a loss from playerBalance
    and balanceOf[player] or credits a win. Under EIP-8151 a player with real code recovers address(0), whose lastState
    and balanceOf are empty at the block: a negative win balance reverts in safeSub on balanceOf[address(0)] = 0,
    so the casino cannot collect the signed loss, while a positive win balance succeeds and credits address(0),
    raising playerBalance and cutting the bankroll; the player''s balance is never debited (a delegation still recovers).
    MEDIUM PQ-15, funds-loss: only the casino''s winnings are at stake and no update path exists. Corrected per
    refuter: What happens, Evidence and mechanism state the dormancy (last recovery block 6,275,881, balances unchanged,
    owner nonce 875 at block 10,000,000 and at the block, live authorized owner) and that a signed loss reverts
    while a signed win credits address(0). Fix: settle open channels at players'' latest signed states before they
    migrate; deploy a replacement that asks real-code players through ERC-1271. Confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: updateState/updateBatch recover the player via ecrecover, a no-address loss reverts while a win credits address(0), no upgrade path, and the card states the path is dormant with a live authorized owner."
  claims: "459754be2cd3459a9c35a5e58717c3328914dc6f60726680a691b65fffab7cca"
related: []
---

## What happens

A player signs each game state off chain; a casino wallet redeems it. With real code at the player, recovery returns address(0): the casino cannot collect a signed loss and a signed win credits address(0); a delegation still recovers. Dormant since block 6,275,881; its owner is live.

## Evidence

- [updateState and updateBatch](https://etherscan.io/address/0x6ba29728e955ff970c94d7ab0a4ff17c628f325a#code) recover the player from the signed state and apply the win or loss to that player's balance.
- The [contract](https://etherscan.io/address/0x6ba29728e955ff970c94d7ab0a4ff17c628f325a) holds 726 EDG at the block, with 602.21629 EDG credited to players and an 85 EDG house bankroll; its balances are unchanged since block 6,275,881.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns no address for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

A state-channel casino in EDG: the player signs each game state off chain and an authorized casino wallet holds it and redeems it in updateState (EdgelessCasino.sol lines 492-502) or updateBatch (464-479); determinePlayer (524-529) returns ecrecover(keccak256(winBalance, gameCount), v, r, s). _updateState (510-516) requires a higher gameCount and calls updatePlayerBalance (539-554), which debits a loss from playerBalance and balanceOf[player] or credits a win. Under EIP-8151 a player with real code recovers address(0), whose lastState and balanceOf are empty at the block: a negative win balance reverts in safeSub on balanceOf[address(0)] = 0, so the casino cannot collect the signed loss and the player avoids it; a positive win balance succeeds and credits address(0), raising playerBalance and cutting the bankroll; the player's balance is never debited (a delegation still recovers). No update path: no upgradeTo selector, the EIP-1967 slot is empty; the setters do not change the check; close() sweeps EDG to the owner and selfdestructs after 30 days. Dormant: the last recovery is block 6,275,881, its balances are unchanged since, and the owner 0x7ab5dfc4 is a live authorized wallet (nonce 875 at block 10,000,000 and at the block), so it could restart the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no ERC-1271 selector in the runtime code; updateState and updateBatch use ecrecover's result directly as the player (lines 476, 526).
- Ruled out: A fixed gas amount: ecrecover gets no gas argument (lines 476, 526).
- Ruled out: A same-call signature: the player signs the state off chain and the casino's wallet settles it later (lines 464-479, 492-502).
- Ruled out: Taking it back without migrating: the player's withdrawal needs requestWithdrawal and an 86,400-second wait (lines 283-285, 299-308), during which an authorized wallet can still settle.
- Ruled out: An EIP-7702 delegation still recovers; only real code at the player stops the check.
- Ruled out: An update path: no upgradeTo selector and the EIP-1967 slot is empty; the setters change only gas settings, caps, waiting time, receivers, the authorized set and the owner (lines 126-136, 192-205, 343-363); close() sweeps EDG to the owner and selfdestructs (lines 70-76, 422-424).
- Ruled out: A direct path to collect the loss: every function that debits a player's balance needs the player's signature or the player's own call (lines 371-403, 464-502, 563-573); withdraw (lines 299-308) is the player's own direct path.
- Ruled out: The casino's own signature in updateState (lines 495-496) is a separate stored-signer notice; withdrawFor and transferToNewContract (lines 371-403) are same-call relayed checks.
- Ruled out: Not closed: closeAt is 0 and the owner is authorized.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
