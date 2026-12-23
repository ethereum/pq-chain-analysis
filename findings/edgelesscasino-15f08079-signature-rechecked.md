---
id: edgelesscasino-15f08079-signature-rechecked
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
  address: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  name: EdgelessCasino
  code: verified
  code_url: https://etherscan.io/address/0x15f08079310e2c9dacaa73c0e450368185724aea#code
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
- id: recover-state
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 372
  - 377
  has: if (authorized[msg.sender])//casino is the sender -> player is the signer return ecrecover(keccak256(winBalance,
    gameCount), v, r, s);
  says: an authorized casino wallet's call recovers the player from the signed game state
  for:
  - action
  - evidence-1
  - justification
  - what
- id: update-state
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 352
  - 364
  has: address player = determinePlayer(winBalance, gameCount, v, r, s);
  says: updateState takes the player from the signed state and both parties can call it
  for:
  - what
- id: apply-state
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 359
  - 363
  has: State storage last = lastState[player]; require(gameCount > last.count); int difference = updatePlayerBalance(player,
    winBalance, last.winBalance, gasCost); lastState[player] = State(gameCount, winBalance);
  says: a higher game count applies the win or loss to the recovered player's balance
  for:
  - action
  - evidence-1
  - justification
- id: debit
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 387
  - 395
  has: difference = safeSub(winBalance, lastWinBalance); int outstanding = safeSub(difference, int(gasCost)); uint
    outs; if(outstanding < 0){ outs = uint256(outstanding * (-1)); playerBalance = safeSub(playerBalance, outs);
    balanceOf[player] = safeSub(balanceOf[player], outs);
  says: a losing state subtracts the loss from the recovered player's balance
  for:
  - evidence-1
  - what
- id: credit
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 396
  - 400
  has: outs = uint256(outstanding); playerBalance = safeAdd(playerBalance, outs); balanceOf[player] = safeAdd(balanceOf[player],
    outs);
  says: a winning state adds the win to the recovered player's balance
  for:
  - evidence-1
  - what
- id: safe-sub
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 12
  - 15
  has: function safeSub(uint a, uint b) pure internal returns(uint) { assert(b <= a); return a - b; }
  says: safeSub asserts the balance covers the amount, so a debit above it reverts
  for:
  - justification
  - what
- id: balance-zero
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: address(0) has no balance at the block
  for:
  - justification
  - what
- id: state-zero
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: lastState(address)(uint128,int128)
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  says: address(0) has no stored state at the block
  for:
  - justification
  - what
- id: authorized-zero
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: authorized(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address(0) is not an authorized casino wallet
  for:
  - what
- id: authorized-wallet
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: authorized(address)(bool)
  args:
  - '0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e'
  is: true
  says: 0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e is an authorized casino wallet at the block
  for:
  - what
- id: wallet-code
  code: '0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e'
  is: empty
  says: the authorized casino wallet has no code
  for:
  - notes
- id: wallet-nonce
  nonce: '0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e'
  is: 158
  says: the authorized casino wallet has sent 158 transactions
  for:
  - notes
- id: owner
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: owner()(address)
  is: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  says: the owner at the block is 0x7ab5dfc486af477c19055d0e34ba0436b32c5e54
  for:
  - notes
- id: owner-code
  code: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: empty
  says: the owner is a plain key account
  for:
  - what
- id: owner-nonce
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 875
  says: the owner has sent 875 transactions
  for:
  - what
- id: owner-nonce-10m
  nonce: '0x7ab5dfc486af477c19055d0e34ba0436b32c5e54'
  is: 875
  at: 10000000
  says: the owner's nonce was already 875 at block 10,000,000
  for:
  - what
- id: loss-reverts
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: updateState(int128,uint128,uint8,bytes32,bytes32)()
  args:
  - -1
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e'
  reverts: true
  says: updateState from the authorized wallet with a no-address recovery and a loss reverts
  for:
  - justification
  - what
- id: win-succeeds
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: updateState(int128,uint128,uint8,bytes32,bytes32)()
  args:
  - 1
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1a0f4dfbb1c83df660d83b9f931512fc7eee4e3e'
  is: 0x
  says: the same call with a winning balance succeeds at the block
  for:
  - what
- id: edg-held
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15f08079310e2c9dacaa73c0e450368185724aea'
  is: '2'
  says: the casino holds 2 EDG at the block
  for:
  - evidence-2
  - what
- id: edg-5588245
  call: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15f08079310e2c9dacaa73c0e450368185724aea'
  is: '2'
  at: 5588245
  says: the casino's EDG balance was the same 2 at block 5,588,245
  for:
  - evidence-2
  - what
- id: player-balance
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: playerBalance()(uint256)
  is: '18010791085281'
  says: playerBalance is 18,010,791,085,281 in 5-decimal units
  for:
  - evidence-2
  - what
- id: playerbal-5588245
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: playerBalance()(uint256)
  is: '18010791085281'
  at: 5588245
  says: playerBalance was the same 18,010,791,085,281 at block 5,588,245
  for:
  - evidence-2
  - what
- id: bankroll
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: bankroll()(uint256)
  reverts: true
  says: bankroll() reverts at the block
  for:
  - evidence-2
- id: close-at
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: closeAt()(uint256)
  is: 0
  says: no close is in progress at the block
  for:
  - what
- id: waiting-time
  call: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: waitingTime()(uint256)
  is: 43200
  says: a direct withdrawal waits 43,200 seconds after the player requests it
  for:
  - notes
- id: request-withdraw
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 200
  - 202
  has: function requestWithdrawal() public{ withdrawAfter[msg.sender] = now + waitingTime; }
  says: a player requests a withdrawal first, setting its wait
  for:
  - notes
- id: withdraw-direct
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 216
  - 224
  has: require(withdrawAfter[msg.sender]>0 && now>withdrawAfter[msg.sender]); withdrawAfter[msg.sender] = 0; uint
    value = safeMul(amount,100000); balanceOf[msg.sender]=safeSub(balanceOf[msg.sender],value); playerBalance =
    safeSub(playerBalance, value); assert(edg.transfer(msg.sender, amount));
  says: withdraw pays the caller its own balance after the wait and checks no signature
  for:
  - notes
- id: no-1271
  bytecode: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - action
- id: no-1271-legacy
  bytecode: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: no-upgrade
  selector: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - action
  - justification
- id: no-impl-slot
  storage: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: close-fn
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 59
  - 63
  has: function closeContract(uint playerBalance) internal{ if(playerBalance == 0) selfdestruct(owner); if(closeAt
    == 0) closeAt = now + 30 days; else if(closeAt < now) selfdestruct(owner); }
  says: close starts a 30-day wait, then selfdestructs to the owner
  for:
  - notes
- id: close-onlyowner
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 264
  - 266
  has: function close() public onlyOwner{ closeContract(playerBalance); }
  says: only the owner can call close
  for:
  - notes
- id: authorize-set
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 330
  - 340
  has: function authorize(address addr) public onlyOwner{ authorized[addr] = true; }
  says: only the owner can add or remove an authorized casino wallet
  for:
  - notes
- id: set-gas-price
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 129
  - 131
  has: function setGasPrice(uint8 price) public onlyOwner{ gasPrice = price; }
  says: setGasPrice only sets the gas charge, not the signature check
  for:
  - notes
- id: change-owner
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 47
  - 49
  has: function changeOwner(address newOwner) onlyOwner public{ owner = newOwner; }
  says: changeOwner changes only the owner, not the signature check
  for:
  - notes
- id: edg-token
  storage: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  slot: '0x7'
  is: '0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c'
  says: the casino's token is EDG at 0x08711d3b02c8758f2fb3ab4e80228418a7f8e39c
  for:
  - evidence-2
- id: five-decimals
  source: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  file: EdgelessCasino.sol
  lines:
  - 238
  - 240
  has: return safeSub(edg.balanceOf(address(this)), playerBalance/100000);
  says: 'playerBalance is tracked with 5 decimals: 100000 units per EDG'
  for:
  - evidence-2
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15f08079310e2c9dacaa73c0e450368185724aea'
  is: '0'
  says: the casino holds 0 ETH at the block
  for:
  - notes
- id: tx-last
  tx: '0x9551551c7c584380fdaff717ed2f8ded5e14fcd12a99048101cfea1c0a52a791'
  to: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  ok: true
  says: a transaction to the contract succeeded at block 5,588,245
  for:
  - what
- id: withdrawal-last
  logs: '0x15f08079310e2c9dacaa73c0e450368185724aea'
  topic: '0x2717ead6b9200dd235aad468c9809ea400fe33ac69b5bfaa6d3e90fc922b6398'
  from: 5586246
  to: 5588245
  count: 2
  has: '0x0000000000000000000000000979d729def0c0e15401896af1a9f1060cc57280'
  says: two Withdrawal events in the 2,000 blocks to 5,588,245, the last in block 5,588,245
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15f08079, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: EdgelessCasino (verified source, 6,182 bytes, not a proxy, no upgrade): updateState (EdgelessCasino.sol
    352-364) takes the player from determinePlayer (372-377), which returns ecrecover(keccak256(winBalance, gameCount),
    v, r, s) when an authorized casino wallet sends, then applies the win or loss to that player''s balance. Under
    EIP-8151 a player with real code recovers address(0): a signed loss reverts in safeSub on balanceOf[address(0)]
    = 0, and a signed win credits address(0); the casino cannot collect the loss, no update path exists, and the
    player gains when the check fails. Dormant since block 5,588,245 (EDG balance 2 and playerBalance 18,010,791,085,281
    unchanged since); owner 0x7ab5dfc4 is a live EOA and 0x1A0F4dfb is still an authorized wallet, so the path can
    restart. Moved from signed-shortcut-lost to signature-rechecked, PQ-15 MEDIUM, funds-loss, confirmed (source).
    Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateState recovers the player from the signed state; a player with real code recovers address(0), a signed loss reverts on balanceOf[0]=0 and a win credits address(0); no upgrade path; dormant since block 5,588,245 with a live owner."
  claims: "fab66434139951c1628bf7e8ec57cede219b1988138bd9e01c01e73fbc5e3371"
related: []
---

## What happens

A player signs each game state off chain; an authorized casino wallet redeems it. With real code at the player, recovery returns address(0): the casino cannot collect a signed loss and a signed win credits address(0); a delegation still recovers. Dormant since block 5,588,245; its owner is live.

## Evidence

- [updateState and determinePlayer](https://etherscan.io/address/0x15f08079310e2c9dacaa73c0e450368185724aea#code) recover the player from the signed state and apply the win or loss to that player's balance.
- The [contract](https://etherscan.io/address/0x15f08079310e2c9dacaa73c0e450368185724aea) holds 2 EDG at the block, with 180,107,910.85281 EDG credited to players and a bankroll call that reverts; its balances are unchanged since block 5,588,245.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns no address for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

A state-channel casino in EDG: the player signs each game state off chain and an authorized casino wallet redeems it in updateState (EdgelessCasino.sol lines 352-364); determinePlayer (372-377) returns ecrecover(keccak256(winBalance, gameCount), v, r, s) when an authorized wallet sends. updateState requires a higher gameCount and calls updatePlayerBalance (387-401), which debits a loss from playerBalance and balanceOf[player] or credits a win. Under EIP-8151 a player with real code recovers address(0), whose lastState and balanceOf are empty at the block: a loss reverts in safeSub on balanceOf[address(0)] = 0, so the casino cannot collect it; a win succeeds and credits address(0); the player's balance is never debited (a delegation still recovers). The amended vouch does not help the casino: only the player's own code can vouch, and the player gains when the check fails. No update path: no upgradeTo selector, the EIP-1967 slot is empty; the setters do not change the check. Dormant: last recovery block 5,588,245; EDG balance (2) and playerBalance (18,010,791,085,281) are unchanged since; owner 0x7ab5dfc4 is a live EOA (nonce 875 at block 10,000,000 and at the block) and 0x1A0F4dfb is still an authorized wallet (nonce 158), so the path can be restarted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no selector in the runtime code; the recovered address is used directly as the player (lines 374, 394, 399).
- Ruled out: Fixed gas: ecrecover gets no gas argument (lines 374, 430).
- Ruled out: Same-call signature: the player signs the state off chain and the casino's wallet settles it later (lines 352-364, 372-377).
- Ruled out: Taking it back without migrating: a direct withdrawal needs requestWithdrawal and a 43,200-second wait (lines 200-202, 216-224), during which an authorized wallet can still settle.
- Ruled out: EIP-7702 delegation still recovers; only real code at the player stops the check.
- Ruled out: Update path: none; the setters change only gas, caps, waiting time, the authorized set and the owner (lines 47-49, 129-131, 247-259, 330-340); close() starts a 30-day close and selfdestructs (lines 59-63, 264-266).
- Ruled out: Direct path to collect the loss: every debit of a player's balance needs the player's signature or the player's own call (lines 316-324, 352-364, 410-419); withdraw is the player's own path.
- Ruled out: The casino's own signature in updateState (lines 355-356) is a separate stored-signer notice; withdrawFor (316-324) and logGameData (410-419) are same-call relayed checks.
- Ruled out: Not closed: closeAt is 0, 0x1a0f4dfb is authorized at the block, and the owner is a live EOA.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
