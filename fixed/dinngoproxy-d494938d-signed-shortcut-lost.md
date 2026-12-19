---
id: dinngoproxy-d494938d-signed-shortcut-lost
format: 2
title: Dinngo depositors moving to real code lose signed trades and must exit first
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves its account to real code; its ETH then leaves only by a 2,300-gas
  transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd494938d0524edadfc239adc2c233e50550fa152'
  name: DinngoProxy
  code: verified
  code_url: https://etherscan.io/address/0x451239b6d8f3c3767612aed9fc681afe186aa145#code
  proxy_of: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  copies: 1
  upgradeable: 'yes'
  admin: '0x737f570ea4b08c97d37b50e3f9c2dfc3f8c225c6'
value:
  usd: 534
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Withdraw every balance before moving the depositor's account to real code, unless the new code accepts a
  2,300-gas ETH transfer.
evidence_level: source
checks:
- id: sig-recover
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1524
  has: address sigAddr = ecrecover(hash.toEthSignedMessageHash(), v, r, s);
  says: _verifySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-match
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1525
  has: require(user == sigAddr);
  says: the recovered address must be the depositor named in the payload
  for:
  - evidence-1
  - justification
  - what
- id: trade-sig
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1448
  has: _verifySig(user, hash, _getOrderR(order), _getOrderS(order), _getOrderV(order));
  says: each order's first fill needs the depositor's signature
  for:
  - evidence-1
  - what
- id: wd-sig
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  lines:
  - 1304
  - 1306
  has: _verifySig(
  says: withdrawByAdmin needs the depositor's signature
  for:
  - evidence-1
  - what
- id: mig-sig
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  lines:
  - 1337
  - 1339
  has: _verifySig(
  says: migrateByAdmin needs the depositor's signature
  for:
  - evidence-1
  - justification
  - what
- id: eth-withdraw
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1271
  has: msg.sender.transfer(amount);
  says: the direct ETH withdrawal pays with a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-locked
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1266
  has: require(_isLocked(msg.sender));
  says: withdraw needs the caller's lock to have passed, and no signature
  for:
  - evidence-2
- id: eth-admin-withdraw
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1322
  has: user.transfer(amount);
  says: withdrawByAdmin also pays ETH with a 2,300-gas transfer
  for:
  - justification
- id: token-withdraw
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  lines:
  - 1280
  - 1289
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: withdrawToken pays the caller's tokens without a signature
  for:
  - action
  - evidence-2
  - what
- id: lock
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1407
  has: lockTimes[msg.sender] = now.add(processTime);
  says: lock() starts the caller's waiting period
  for:
  - action
  - what
- id: process-time
  call: '0xd494938d0524edadfc239adc2c233e50550fa152'
  fn: processTime()(uint256)
  is: 7776000
  says: the waiting period is 90 days at the block
  for:
  - what
- id: deposit
  source: '0x451239b6d8f3c3767612aed9fc681afe186aa145'
  file: Dinngo.sol
  line: 1240
  has: balances[address(0)][msg.sender] = balances[address(0)][msg.sender].add(msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: wallet-eth
  call: '0xd494938d0524edadfc239adc2c233e50550fa152'
  fn: balances(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xa4589bb891d020aad7681ff49c0f3911c793255e'
  is: 0
  says: the exchange's fee wallet (user 0) holds no ETH inside the exchange
  for:
  - whose
- id: impl
  storage: '0xd494938d0524edadfc239adc2c233e50550fa152'
  slot: '0x3b2ff02c0f36dba7cc1b20a669e540b974575f04ef71846d482983efb03bebb4'
  is: '0x000000000000000000000000451239b6d8f3c3767612aed9fc681afe186aa145'
  says: the proxy's implementation slot names 0x451239b6
  for:
  - evidence-3
  - proxy_of
- id: delegate
  source: '0xd494938d0524edadfc239adc2c233e50550fa152'
  file: DinngoProxy.sol
  lines:
  - 594
  - 596
  has: _implementation().delegatecall(
  says: the proxy forwards settle to the implementation by delegatecall
  for:
  - evidence-3
  - proxy_of
- id: register
  source: '0xd494938d0524edadfc239adc2c233e50550fa152'
  file: DinngoProxy.sol
  line: 323
  has: function register(address implementation) external onlyOwner {
  says: the owner registers a new implementation
  for:
  - evidence-3
  - upgradeable
- id: upgrade-announced
  source: '0xd494938d0524edadfc239adc2c233e50550fa152'
  file: DinngoProxy.sol
  lines:
  - 342
  - 345
  has: _setImplementation(_registration());
  says: the owner applies the registered implementation once its time has come
  for:
  - evidence-3
  - upgradeable
- id: timelock
  source: '0xd494938d0524edadfc239adc2c233e50550fa152'
  file: DinngoProxy.sol
  line: 309
  has: uint256 private constant UPGRADE_TIME = 14 days;
  says: a registered implementation waits 14 days
  for:
  - evidence-3
- id: owner
  call: '0xd494938d0524edadfc239adc2c233e50550fa152'
  fn: owner()(address)
  is: '0x737f570ea4b08c97d37b50e3f9c2dfc3f8c225c6'
  says: the proxy's owner at the block
  for:
  - evidence-3
  - upgradeable
- id: owner-eoa
  code: '0x737f570ea4b08c97d37b50e3f9c2dfc3f8c225c6'
  is: empty
  says: the owner is a key without code, not a dead or zero address
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d494938d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DinngoProxy: trades, admin-relayed withdrawals and migrations accept the depositor''s ECDSA signature
    only, no ERC-1271; direct withdraw stays, but ETH leaves only by a 2,300-gas transfer. PQ-19, INFORMATIONAL
    (re-rated from LOW), funds-locked; users'' funds. proxy_of read from the custom implementation slot. Refuter
    agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySig (Dinngo.sol:1517-1526) is ECDSA only, used by _trade, withdrawByAdmin, migrateByAdmin; withdraw pays ETH by transfer after lock (1265-1271), withdrawToken (1280)"
  claims: "e8b22ed23db5b57d81377dd6fb6af8479bcc1a2f367cb2ac963a9d240575648a"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends lock and withdraw itself after the lock period (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin's signed withdrawal is vouched by the depositor's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends lock and withdraw itself after the lock period (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "e8b22ed23db5b57d81377dd6fb6af8479bcc1a2f367cb2ac963a9d240575648a"
related: []
---

## What happens

This exchange settles trades, relayed withdrawals and migrations on a depositor's ECDSA signature, without ERC-1271. A depositor whose account takes real code loses these; an EIP-7702 delegation keeps working. It can still withdraw after a 90-day lock, but ETH leaves only by a 2,300-gas transfer.

## Evidence

- [_verifySig](https://etherscan.io/address/0x451239b6d8f3c3767612aed9fc681afe186aa145#code) requires ecrecover to return the depositor; settle, withdrawByAdmin and migrateByAdmin call it.
- [withdraw](https://etherscan.io/address/0x451239b6d8f3c3767612aed9fc681afe186aa145#code) pays ETH with msg.sender.transfer once the caller's lock has passed; withdrawToken pays tokens.
- The [proxy](https://etherscan.io/address/0xd494938d0524edadfc239adc2c233e50550fa152#code) runs that code by delegatecall; its owner can switch it after a 14-day notice.

## Reviewer notes

### Mechanism

The proxy keeps all state and forwards each call by delegatecall to the implementation named in the slot keccak256("dinngo.proxy.implementation"). In the implementation, _verifySig (lines 1517-1526) recovers the signer of the eth-signed hash with ecrecover and requires it to equal the user named in the payload; it has no ERC-1271 branch. settle (admin only, via _trade line 1448), withdrawByAdmin (lines 1296-1326) and migrateByAdmin (lines 1333-1357) call it. There is no direct trade function, so trading needs the signature. The direct exit is lock() (sets lockTimes to now + processTime, 90 days at the block), then withdraw (ETH, msg.sender.transfer, 2,300 gas) or withdrawToken (safeTransfer). withdrawByAdmin also pays ETH with transfer. A depositor whose account takes real code keeps tokens via withdrawToken, but ETH reaches it only if the new code accepts a 2,300-gas transfer. The owner (an EOA) can register a new implementation and apply it after 14 days (register, upgradeAnnounced).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySig is pure and only compares the recovered address (lines 1517-1526).
- Ruled out: a rated issue that breaks with nobody migrating: ecrecover is the Solidity built-in, which forwards all gas, so no fixed gas amount is given to the precompile.
- Ruled out: an unused address: the proxy holds about 0.29 ETH credited to depositors, and the fee wallet's in-exchange ETH balance is 0; its implementation 0x451239b6 was removed as never used alone.
- Ruled out: a signature another party already acted on: orders are checked in the same settle call that fills them, and a depositor can leave by lock and withdraw without signing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
