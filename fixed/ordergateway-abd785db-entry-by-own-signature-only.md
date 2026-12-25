---
id: ordergateway-abd785db-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code cannot have another party fill an order
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabd785db74609461ec10d023625d3e09a16746d0'
  name: OrderGateway
  project: 0xcert
  code: verified
  code_url: https://etherscan.io/address/0xabd785db74609461ec10d023625d3e09a16746d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to have open orders filled or cancel them before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: taker
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  line: 564
  has: require(_data.taker == msg.sender, TAKER_NOT_EQUAL_TO_SENDER);
  says: perform must be sent by the order's taker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: perform-sig
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  lines:
  - 568
  - 575
  has: isValidSignature( _data.maker, claim, _signature
  says: perform checks the signature against the order's maker
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  line: 671
  has: return _signer == ecrecover(
  says: isValidSignature compares the ecrecover result with the signer argument, the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  line: 600
  has: require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);
  says: cancel needs the maker as sender and no signature
  for:
  - action
  - what
- id: from
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  lines:
  - 742
  - 743
  has: from == _order.maker || from == _order.taker,
  says: a transfer moves assets only from the maker or the taker
  for:
  - evidence-2
  - what
- id: transfer
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  line: 747
  has: Proxy(idToProxy[_order.actions[i].proxy]).execute(
  says: assets move through the enabled proxy from the party's own account
  for:
  - evidence-2
  - what
- id: team
  source: '0xabd785db74609461ec10d023625d3e09a16746d0'
  file: OrderGateway.sol
  line: 55
  has: 0xcert Protocol convention
  says: the verified source names the 0xcert protocol
  for:
  - project
- id: no-1271
  selector: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xabd785db74609461ec10d023625d3e09a16746d0'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: code
  code: '0xabd785db74609461ec10d023625d3e09a16746d0'
  is: contract
  bytes: 6911
  says: the address runs its verified code directly
  for:
  - notes
- id: no-proxy
  storage: '0xabd785db74609461ec10d023625d3e09a16746d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: proxy0
  call: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: idToProxy(uint32)(address)
  args:
  - 0
  is: '0x730dc765471340f68774A415E15f1cBc06d37BCE'
  says: proxy 0 is set
  for:
  - evidence-2
- id: proxy1
  call: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: idToProxy(uint32)(address)
  args:
  - 1
  is: '0xcadd178eb978B07B19C8c7F04A54fa337D9c4d8c'
  says: proxy 1 is set
  for:
  - notes
- id: proxy2
  call: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: idToProxy(uint32)(address)
  args:
  - 2
  is: '0x28386bCdC913A0f5639C6ae70FF46E7BaCbB207D'
  says: proxy 2 is set
  for:
  - notes
- id: proxy3
  call: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: idToProxy(uint32)(address)
  args:
  - 3
  is: '0x4FE96F8b4C6Cfa819A4162AC4630787c191471e4'
  says: proxy 3 is set
  for:
  - notes
- id: proxy4-none
  call: '0xabd785db74609461ec10d023625d3e09a16746d0'
  fn: idToProxy(uint32)(address)
  args:
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: index 4 is empty, so proxies 0 to 3 are the set ones
  for:
  - notes
- id: able0
  call: '0x730dc765471340f68774a415e15f1cbc06d37bce'
  fn: isAble(address,uint256)(bool)
  args:
  - '0xabd785db74609461ec10d023625d3e09a16746d0'
  - 2
  is: true
  says: proxy 0 lets this gateway execute
  for:
  - evidence-2
- id: able1
  call: '0xcadd178eb978b07b19c8c7f04a54fa337d9c4d8c'
  fn: isAble(address,uint256)(bool)
  args:
  - '0xabd785db74609461ec10d023625d3e09a16746d0'
  - 2
  is: true
  says: proxy 1 lets this gateway execute
  for:
  - notes
- id: able2
  call: '0x28386bcdc913a0f5639c6ae70ff46e7bacbb207d'
  fn: isAble(address,uint256)(bool)
  args:
  - '0xabd785db74609461ec10d023625d3e09a16746d0'
  - 2
  is: true
  says: proxy 2 lets this gateway execute
  for:
  - notes
- id: able3
  call: '0x4fe96f8b4c6cfa819a4162ac4630787c191471e4'
  fn: isAble(address,uint256)(bool)
  args:
  - '0xabd785db74609461ec10d023625d3e09a16746d0'
  - 2
  is: true
  says: proxy 3 lets this gateway execute
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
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
- who: r-abd785db, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OrderGateway 0xabd785db: perform (OrderGateway.sol 558-589) requires taker == msg.sender (564) and
    calls isValidSignature(_data.maker, claim, signature) (568-575), which recovers with ecrecover under three prefixes
    (671, 684, 697) and compares the result with the maker; no ERC-1271 branch. Passing runs the order''s actions
    through idToProxy (712-755): a transfer needs from == maker or taker (742-743) and calls Proxy.execute (747);
    create needs the maker''s ability 32 (727). cancel (595-611) needs msg.sender == maker (600). At the block proxies
    0-3 grant this gateway ability 2, so the path is live. PQ-21 entry-by-own-signature-only, migration notice,
    INFORMATIONAL, liveness: a maker whose account takes real code cannot have another party fill its order; the
    taker sends perform and the maker''s account is never called before the check, so the maker cannot vouch; unfixed:
    no-vouch (lead ruling #4197). No ERC-1271 path; the gateway holds no deposits; 0 ETH held. Refuter r-abd785db
    agreed; author a-abd785db (subagent) and refuter written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: perform requires the taker as sender and recovers the maker with ecrecover, cancel requires the maker, proxies 0-3 grant the gateway ability 2, there is no ERC-1271 path, and the gateway holds no ETH."
  claims: "44fd6bedb26326876dd60647acbf47ddbdb5826a1128e0d4716507d8e7d15469"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "dc18ced02808e47c11988496c2d6482f3caae721a34aa4aaf8e0eff35c44d25c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: taker shows perform must be sent by the order's taker, who loses the trade when the maker's signature fails, so it calls that wallet first: covered"
  claims: "dc18ced02808e47c11988496c2d6482f3caae721a34aa4aaf8e0eff35c44d25c"
related: []
---

## What happens

The gateway fills an order when its taker sends it and ecrecover returns the maker. The taker loses the trade if the maker's signature fails, so it can call the maker's wallet first, which vouches. The maker's tokens stay in its wallet, and it can cancel directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xabd785db74609461ec10d023625d3e09a16746d0#code) accepts an order only if ecrecover returns its maker; the code has no ERC-1271 path.
- [perform](https://etherscan.io/address/0xabd785db74609461ec10d023625d3e09a16746d0#code) requires the order's taker to send it, then moves the parties' own assets through a proxy enabled for this gateway.
- The [amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

perform (OrderGateway.sol lines 558-589) requires taker == msg.sender (564) and an unexpired order (565), hashes the order with getOrderDataClaim (618-652) and requires isValidSignature(_data.maker, claim, signature) (568-575). isValidSignature (660-706) recovers with ecrecover under three prefixes (eth_sign 671, trezor 684, raw EIP-712 697) and compares the result with the maker; there is no ERC-1271 branch. The actions then run (712-755) through idToProxy: a transfer needs from == maker or taker (742-743) and calls Proxy.execute (747); a create needs the maker to hold ability 32 on the token (727) and calls XcertCreateProxy.create (731). cancel (595-611) needs msg.sender == maker (600), no signature. At the block proxies 0 to 3 are set and each grants this gateway ability 2 (isAble(gateway, 2) true); index 4 is zero, so the signed path is live. Under EIP-8151 a maker with real code recovers nothing, so a taker's fill fails; the gateway holds no deposits, since assets move straight from the parties' own accounts through the proxy. The taker sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the source has none and the runtime code has neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector.
- Ruled out: a direct way for a maker to place an order: perform (568-575) needs the maker's signature, cancel (600) only cancels, and setProxy (542-551) needs ability 2 on this gateway.
- Ruled out: a proxy or implementation: the EIP-1967 implementation slot is empty, the source has no delegatecall, and the address runs its own code.
- Ruled out: an upgrade: the code has no upgradeTo selector and the address is not a proxy.
- Ruled out: a closed path: proxies 0 to 3 are set at the block and each grants this gateway its execute ability (isAble(gateway, 2) true), so a fill with a proxy action runs.
- Ruled out: a fixed or tight gas amount: ecrecover is called from Solidity with all remaining gas (671-702), and the dossier lists no transactions or replays.
- Ruled out: a signature rechecked later after another party relied on it: perform checks the maker's signature in the same call that runs the order's actions.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
