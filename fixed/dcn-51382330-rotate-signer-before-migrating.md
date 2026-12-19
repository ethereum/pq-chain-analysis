---
id: dcn-51382330-rotate-signer-before-migrating
format: 2
title: DCN limit-update trade key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed limit updates stop counting once the trade key's account takes real code; the key can be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51382330280f5198ff415d54646cbea59593973c'
  name: DCN
  code: verified
  code_url: https://etherscan.io/address/0x51382330280f5198ff415d54646cbea59593973c#code
  copies: 2
  family: d1c513168318464fae0f635d4d3b4412
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new trade key with user_set_trade_address and reopen the session with it before the old key's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  line: 1505
  has: uint256 recovered_address = uint256(ecrecover(
  says: exchange_set_limits recovers the signature's address with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  lines:
  - 1514
  - 1515
  has: if iszero(eq(recovered_address, trade_address))
  says: the recovered address must equal the session's stored trade address, else the update reverts
  for:
  - evidence-1
  - justification
  - what
- id: ownergate
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  lines:
  - 1417
  - 1418
  has: if iszero(eq(caller, exchange_owner))
  says: only the exchange's owner can call exchange_set_limits
  for:
  - what
- id: session
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  lines:
  - 912
  - 913
  has: sstore(add(session_ptr, 1), caller)
  says: the session's trade key is the caller that opens the session once the previous one has expired
  for:
  - action
  - justification
- id: settrade
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  line: 451
  has: function user_set_trade_address(uint64 user_id, address trade_address) public
  says: the user's trade address can be replaced by the user's recovery address
  for:
  - action
  - justification
- id: lockbit
  source: '0x51382330280f5198ff415d54646cbea59593973c'
  file: DCN.sol
  lines:
  - 1400
  - 1401
  has: if and(locked_features, 0x100)
  says: exchange_set_limits reverts while feature bit 0x100 is locked
  for:
  - what
- id: locked
  call: '0x51382330280f5198ff415d54646cbea59593973c'
  data: '0xcd347329'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000'
  says: get_security_state returns every feature locked (all ones), all proposed too, and no unlock time
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: it holds no WETH
  for:
  - what
- id: dai
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: it holds no DAI
  for:
  - what
- id: zrx
  call: '0xe41d2489571d322189246dafa5ebde1f4699f498'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: it holds no ZRX
  for:
  - what
- id: btc
  call: '0xb6ed7644c69416d67b522e20bc294a9a9b405b31'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: it holds no 0xBTC
  for:
  - what
- id: bat
  call: '0x0d8775f648430679a709e98d2b0cb6250d2887ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51382330280f5198ff415d54646cbea59593973c'
  is: '0'
  says: it holds no BAT
  for:
  - what
- id: usersession
  call: '0x51382330280f5198ff415d54646cbea59593973c'
  data: '0x77547cb800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000005d1ba4d7000000000000000000000000dd817b4844f0681ab88c76f7c2a185a7dd649b64'
  says: user 0's session with the exchange expired at timestamp 1562092759 (2019) and names trade key 0xDD81...9B64
  for:
  - evidence-2
- id: no1271
  selector: '0x51382330280f5198ff415d54646cbea59593973c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - notes
- id: tradekey
  code: '0xdd817b4844f0681ab88c76f7c2a185a7dd649b64'
  is: empty
  says: the trade key is a plain account with no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-51382330, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DCN exchange (unverified): exchange_set_limits trusts the session''s stored trade key through ECDSA
    only; every feature is locked and the only session expired in 2019, the creator (a live plain account, nonce
    91) can lift the lock after a two-day delay, so it is dormant and not closed; the action (user_set_trade_address)
    is not gated by the lock bits; the contract holds $0; whose unestablished. Candidate INFORMATIONAL PQ-17; refuter
    agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DCN.sol:1505,1514-1515 recover vs session trade key; set_limits locked now but creator can propose/set unlock (security_propose, security_set_proposed), so not closed for good"
  claims: "e16e6b23862d876b3469d007a17e698e7530c908af5223fa6c817014dad9d200"
related: []
---

## What happens

DCN's exchange_set_limits applies a limit update only if its signature recovers to the session's stored trade key. A trade key whose account takes real code stops counting; an EIP-7702 delegation keeps working. Every DCN feature is locked now, and it holds no ETH and none of its five listed tokens.

## Evidence

- [exchange_set_limits](https://etherscan.io/address/0x51382330280f5198ff415d54646cbea59593973c#code) reverts unless the recovered address equals the session's trade key.
- [Its only user session](https://etherscan.io/address/0x51382330280f5198ff415d54646cbea59593973c#readContract) expired in 2019; its trade key has no code.

## Reviewer notes

### Mechanism

exchange_set_limits (DCN.sol 1390-1530) can be called only by the exchange's owner (1417-1418). For each 65-byte signature it hashes the limit update, calls ecrecover (1505) and requires the result to equal the stored trade address of the user's session with that exchange (1514-1515). That session key is written only by user_session_set_unlock_at (912-913), from the caller, and only when the previous session has expired; the user's trade address itself is changed by the user's recovery address with user_set_trade_address (451-461). There is no ERC-1271 path and no second recovery. Under EIP-8151 ecrecover returns nothing for a signer account with real code, so the comparison fails and limit updates for that session revert. The trade key's direct calls (session unlock, market reset, transfer from session) need no signature. The creator can lift the lock: security_propose with fewer locked features, then security_set_proposed after the delay of 172,800 seconds (DCN.sol 328-360).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the code has no ERC-1271 call; selector 0x1626ba7e is absent from the runtime code; the recovered address is only compared with the stored key.
- Ruled out: key-state: the trade key 0xDD81...9B64 is a plain account with no code at the block (nonce 39); it is also the user's withdraw and recovery address, for both registered users.
- Ruled out: path-closed: all features are locked (locked_features all ones) but the creator, a plain account with no code, can propose an unlock and apply it after two days; not closed for good, so the card states the dormancy.
- Ruled out: direct-path: no function sets limits by direct call; user_market_reset only zeroes a market's limits.
- Ruled out: gas: the ecrecover staticcall forwards all remaining gas (GAS opcode before the call), not a constant; no PQ-14 card needed. [INFERENCE from bytecode]
- Ruled out: value-whose: no ETH and none of the five listed tokens (WETH, DAI, ZRX, 0xBTC, BAT) at the block, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
