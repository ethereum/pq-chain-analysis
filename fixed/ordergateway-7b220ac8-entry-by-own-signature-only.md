---
id: ordergateway-7b220ac8-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer offer signed orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  name: OrderGateway
  project: 0xcert
  code: verified
  code_url: https://etherscan.io/address/0x7b220ac85b7ae8af1ceccc44e183a862da2ed517#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to settle or cancel open orders before their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: taker
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 1884
  has: require(_data.taker == msg.sender, TAKER_NOT_EQUAL_TO_SENDER);
  says: perform must be sent by the taker named in the order
  for:
  - evidence-1
  - justification
  - what
- id: maker-sig
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  lines:
  - 1888
  - 1895
  has: _data.maker,
  says: perform requires a valid signature of the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-ethsign
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 1994
  has: return _signer == ecrecover(
  says: an eth_sign signature counts only when ecrecover returns the maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec-trezor
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 2007
  has: return _signer == ecrecover(
  says: a Trezor signature counts only when ecrecover returns the maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec-712
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 2020
  has: return _signer == ecrecover(
  says: an EIP-712 signature counts only when ecrecover returns the maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-kind
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 2028
  has: revert(INVALID_SIGNATURE_KIND);
  says: any other signature kind reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 1923
  has: require(_data.maker == msg.sender, MAKER_NOT_EQUAL_TO_SENDER);
  says: cancel needs the maker as sender and takes no signature
  for:
  - action
  - what
- id: cancel-set
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 1928
  has: orderCancelled[claim] = true;
  says: cancel marks the order cancelled
  for:
  - action
  - what
- id: from
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  lines:
  - 2064
  - 2068
  has: from == _order.maker
  says: a transfer takes assets from the maker or the taker
  for:
  - what
- id: transfer
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  lines:
  - 2070
  - 2075
  has: Proxy(proxies[_order.actions[i].proxy]).execute(
  says: a transfer goes through a stored proxy, straight from that party's account
  for:
  - what
- id: create
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  lines:
  - 2049
  - 2052
  has: isAble(_order.maker, ABILITY_ALLOW_CREATE_ASSET)
  says: a create action needs the maker to hold the create ability on the asset contract
  for:
  - notes
- id: team
  ref: https://github.com/0xcert/docs/blob/9a6f16460f4b452837b92747f7bb5aada3455f5e/framework/v1/api/ethereum.md#L2441
  says: 0xcert's own documentation names this address its mainnet OrderGateway of versions 1.0.0 to 1.4.0, under
    Archive
  for:
  - evidence-3
  - project
  - what
- id: project-line
  source: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  file: OrderGateway.sol
  line: 54
  has: representing 0xcert Protocol convention
  says: the verified source names the 0xcert Protocol convention
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless that account vouches in the same transaction; an EIP-7702 delegation recovers
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-2
- id: no-proxy
  storage: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: count
  storage: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  slot: '0x1'
  is: 4
  says: the proxies array has four entries
  for:
  - evidence-3
- id: manager
  call: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  fn: addressToAbility(address)(uint256)
  args:
  - '0xc126C125a93c14FD4F667D430fab386d347513df'
  is: 3
  says: the deployer still holds the abilities to manage abilities and to set proxies
  for:
  - notes
- id: proxy0
  call: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  fn: proxies(uint256)(address)
  args:
  - 0
  is: '0x730dc765471340f68774A415E15f1cBc06d37BCE'
  says: proxy 0 is set (the create proxy)
  for:
  - evidence-3
- id: able0
  call: '0x730dc765471340f68774a415e15f1cbc06d37bce'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  - 2
  is: true
  says: proxy 0 lets this gateway execute
  for:
  - evidence-3
- id: proxy1
  call: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  fn: proxies(uint256)(address)
  args:
  - 1
  is: '0xcadd178eb978B07B19C8c7F04A54fa337D9c4d8c'
  says: proxy 1 is set (the token transfer proxy)
  for:
  - evidence-3
- id: able1
  call: '0xcadd178eb978b07b19c8c7f04a54fa337d9c4d8c'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  - 2
  is: true
  says: proxy 1 lets this gateway execute
  for:
  - evidence-3
- id: proxy2
  call: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  fn: proxies(uint256)(address)
  args:
  - 2
  is: '0x28386bCdC913A0f5639C6ae70FF46E7BaCbB207D'
  says: proxy 2 is set (the NFT transfer proxy)
  for:
  - evidence-3
- id: able2
  call: '0x28386bcdc913a0f5639c6ae70ff46e7bacbb207d'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  - 2
  is: true
  says: proxy 2 lets this gateway execute
  for:
  - evidence-3
- id: proxy3
  call: '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  fn: proxies(uint256)(address)
  args:
  - 3
  is: '0x4FE96F8b4C6Cfa819A4162AC4630787c191471e4'
  says: proxy 3 is set (the NFT safe transfer proxy)
  for:
  - evidence-3
- id: able3
  call: '0x4fe96f8b4c6cfa819a4162ac4630787c191471e4'
  fn: isAble(address,uint256)(bool)
  args:
  - '0x7b220ac85b7ae8af1ceccc44e183a862da2ed517'
  - 2
  is: true
  says: proxy 3 lets this gateway execute
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b220ac8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xcert order gateway, an archived version still set up at the block; PQ-21, INFORMATIONAL. perform
    needs the maker''s own ECDSA signature and only the order''s taker can send it. unfixed: no-vouch under the
    ruling of 2026-12-21 on #209: the signer is the one who loses, and someone else sends the checking call. The
    refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: perform needs the taker as sender (1884) and ecrecover equal to the maker (1888-1895, 1994-2020); no function offers an order directly; the four proxies still let this gateway execute."
  claims: "8c9ec92a010e48ee924b706764913fd6a147e0bb749517f9d23023c8c65aa065"
- who: "skylenet:T-01a2a2ea-f18b-7197-a32e-8f9efaa4ae26, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: project 0xcert is backed by OrderGateway.sol line 54 naming the 0xcert Protocol convention; all checks pass on the node."
  claims: "4115d7b94223f98d40b6f165da046b2fea0f5bdb84b11cca319c2f767068b320"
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
  claims: "86ee5905ac4812ba4128d35a6ec9ad4f02f2d0f544edd4336d41bb75d2270709"
related: []
---

## What happens

This 0xcert gateway swaps assets when the taker sends an order the maker signed with ECDSA. The maker can still cancel directly. The taker sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [perform](https://etherscan.io/address/0x7b220ac85b7ae8af1ceccc44e183a862da2ed517#code) requires the taker as sender and a valid signature of the order's maker.
- [isValidSignature](https://etherscan.io/address/0x7b220ac85b7ae8af1ceccc44e183a862da2ed517#code) compares ecrecover's answer with the maker for each signature kind; it never asks the maker's account.
- [0xcert's documentation](https://github.com/0xcert/docs/blob/9a6f16460f4b452837b92747f7bb5aada3455f5e/framework/v1/api/ethereum.md#L2441) lists this gateway as archived; its four proxies still accept it.

## Reviewer notes

### Mechanism

perform (lines 1878-1909) requires taker == msg.sender (1884) and an unexpired order (1885), hashes the order (1941-1975) and requires isValidSignature(maker, claim, signature) (1888-1895). isValidSignature (1983-2029) runs ecrecover under three message formats (1994, 2007, 2020) and compares the result with the maker. The order must be neither cancelled nor performed (1897-1898). _doActions (2035-2078) then runs each action through proxies[i]: a transfer takes assets from the maker or the taker (2064-2068) through Proxy.execute (2070); a create needs the maker to hold ability 32 on the asset contract (2050). cancel (1918-1934) needs only the maker as sender. At the block four proxies are set and each grants this gateway its execute ability, so the signed path is open. An account with ability 2 can add or remove proxies (1847-1870); the deployer still holds it. Under EIP-8151 a maker with real code recovers to nothing and the fill reverts. The maker's own code would have to run earlier in the taker's transaction, and perform never calls it before the check. The taker sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature has none and both selectors are absent from the runtime code.
- Ruled out: a direct way to offer an order: perform needs the maker's signature, cancel only cancels. An account can take an order that the other side signs, which needs that side's signature instead.
- Ruled out: the maker sending the check itself: the sender must be the taker (1884); an order whose maker is also its taker has no other party.
- Ruled out: a closed path: there is no pause; the four proxies are set and enable this gateway. 0xcert's documentation lists the gateway under Archive (versions 1.0.0 to 1.4.0), which closes nothing on chain.
- Ruled out: a signature relied on earlier and checked later: the taker gives its side in the same call that checks the maker's signature.
- Ruled out: a failure with nobody migrating: Solidity's ecrecover gets all remaining gas, no fixed amount.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the verified source of this address runs directly.
- Ruled out: not read: recent use of this address; the dossier has no transactions for it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
