---
id: dinngoproxy-d494938d-signed-shortcut-lost
format: 2
title: "Dinngo ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "ed56a506ae912769fb0ae1f7598e6e5d9c3ecfa589cbdb34220da6c7ba7b590d"
related: []
---

## What happens

The direct withdrawal follows a 90-day lock. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [_verifySig](https://etherscan.io/address/0x451239b6d8f3c3767612aed9fc681afe186aa145#code) requires ecrecover to return the depositor; settle, withdrawByAdmin and migrateByAdmin call it.
- [withdraw](https://etherscan.io/address/0x451239b6d8f3c3767612aed9fc681afe186aa145#code) pays ETH with msg.sender.transfer once the caller's lock has passed; withdrawToken pays tokens.
- The [proxy](https://etherscan.io/address/0xd494938d0524edadfc239adc2c233e50550fa152#code) runs that code by delegatecall; its owner can switch it after a 14-day notice.

## Reviewer notes

### Mechanism

The direct withdrawal follows a 90-day lock. The direct ETH withdrawal pays with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
