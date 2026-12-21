---
id: pendleerc20withadapterandsupplycapsy-a72f23ac-signed-shortcut-lost
format: 2
title: SY-USDx holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  name: PendleERC20WithAdapterAndSupplyCapSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c#code
  proxy_of: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-USDx holders whose accounts will take real code to call approve instead of signing permits.
evidence_level: source
checks:
- id: symbol
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: symbol()(string)
  is: SY-USDx
  says: the token at this address is SY-USDx and is initialized
  for:
  - what
- id: supply
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no SY-USDx is in supply at the block
  for:
  - what
- id: not-paused
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused, so transfers and mints run
  for:
  - what
- id: cap
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: supplyCap()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the supply cap is the uint256 maximum, so it does not stop deposits
  for:
  - what
- id: yt-usdx
  call: '0xa1fa7777974312f7d801a8880714a218f76233f8'
  fn: symbol()(string)
  is: USDx
  says: the token deposited, yieldToken 0xa1fa7777, is USDx
  for:
  - what
- id: yield-token
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: yieldToken()(address)
  is: '0xa1fA7777974312f7d801A8880714a218F76233f8'
  says: SY-USDx wraps the token at 0xa1fa7777
  for:
  - notes
- id: deposit
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the caller's tokens and mints shares to the receiver, so balances are depositors' own
  for:
  - what
  - whose
- id: permit
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 45
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit checks the deadline, uses the holder's nonce, recovers the signer and reverts unless it equals the
    holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 272
  - 277
  has: _allowances[owner][spender] = amount;
  says: _approve only rejects zero addresses and checks no pause flag
  for:
  - notes
- id: pause-hook
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 178
  has: whenNotPaused
  says: the pause flag guards the transfer hook, not permit
  for:
  - notes
- id: pause-setter
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 170
  - 176
  has: function unpause() external onlyOwner
  says: only the owner pauses and unpauses
  for:
  - notes
- id: owner
  call: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  fn: owner()(address)
  is: '0x98FA74aEb7C9e941500FbBE9E7950C179b76a52b'
  says: the owner is 0x98fa74ae
  for:
  - notes
- id: owner-nonce
  nonce: '0x98fa74aeb7c9e941500fbbe9e7950c179b76a52b'
  min: 1
  says: the owner key has sent transactions
  for:
  - notes
- id: owner-code
  code: '0x98fa74aeb7c9e941500fbbe9e7950c179b76a52b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: sel-permit
  selector: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: impl
  storage: '0xa72f23ac29b59fbb2fc240f1fd0257e381b5a4e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  says: the proxy runs PendleERC20WithAdapterAndSupplyCapSY 0x2e1ec118
  for:
  - notes
- id: proxyadmin-owner
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1'
  says: the proxy admin is owned by 0x8119ec16
  for:
  - notes
- id: safe-threshold
  call: '0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1'
  fn: getThreshold()(uint256)
  is: '3'
  says: 0x8119ec16 is a Safe with threshold 3
  for:
  - notes
- id: team
  source: '0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a72f23ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Pendle SY-USDx permit is ECDSA only, no ERC-1271 path; approve stays open.
    Live at the block: permit checks only deadline, nonce and signer; not paused, supply cap at max, deposits open,
    supply 0. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa against the holder, no-1271, approve direct; step 6: live, not-paused, cap at max, deposits open, supply 0 as stated"
  claims: "6e899ce71218e95bb8d14a4e95b4233c0a4c2c8a5434ced89fe4032b09118cd9"
related: []
---

## What happens

SY-USDx has no supply at the block and takes USDx deposits; a holder approves a spender by call or by signed permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x2e1ec118a330f3b73f2917979396e1c37a2b8a2c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The transparent proxy delegates to PendleERC20WithAdapterAndSupplyCapSY 0x2e1ec118 (SYBaseUpg, which inherits PendleERC20PermitUpg). permit (PendleERC20PermitUpg.sol lines 36-55) checks the signer's own deadline, hashes the EIP-712 Permit struct with the holder's nonce (a per-holder counter, consumed on use), calls ECDSA.recover (plain ecrecover, no fixed gas, ECDSA.sol line 139), requires the recovered address to equal owner, then calls _approve, which only rejects zero addresses (lines 272-277). No pause flag, window, cap or other contract is on this path: whenNotPaused sits only on the transfer hook (SYBaseUpg line 178), so pause affects transfers, mints and burns, not permit. approve (PendleERC20Upg.sol lines 144-148) sets the same allowance for msg.sender. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. State at block 26,438,999: name SY USDx, totalSupply 0, paused false, supplyCap at the uint256 maximum, adapter unset (USDx 0xa1fa7777 is the only token in), owner 0x98fa74ae (no code, nonce 608), which can pause, unpause, updateSupplyCap and setAdapter. The proxy admin 0xa28c08f1 is a ProxyAdmin owned by a Safe 1.4.1 with threshold 3, which can upgrade the implementation. The permit path is open at the block; with no supply it moves nothing until someone deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: a guard that closes permit: permit checks only the deadline, the holder's nonce and the signer; pause guards only the transfer hook (SYBaseUpg line 178) and paused() is false at the block.
- Ruled out: an override of permit or approve further down: SYBaseUpg, PendleERC20WithAdapterSY and PendleERC20WithAdapterAndSupplyCapSY override neither; OpenZeppelin's ERC20Permit is in the sources but not inherited.
- Ruled out: another signed function: permit is the only function in the sources that recovers a signature; claimOffchainRewards is gated by msg.sender == offchainRewardManager.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and redeem, which take no signature.
- Ruled out: the implementation 0x2e1ec118 as a card of its own: it has its own row; this card is the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
