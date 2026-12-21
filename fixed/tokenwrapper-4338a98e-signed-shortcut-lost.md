---
id: tokenwrapper-4338a98e-signed-shortcut-lost
format: 2
title: gEKUBO Mar26 has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds it at the block; if anyone wraps EKUBO, holders moving to real code lose only permit,
  not approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  name: TokenWrapper
  code: verified
  code_url: https://etherscan.io/address/0x4338a98e9aec8f3c9becf1b160925942b90a5081#code
  copies: 4
  family: 172e8f57cbfec452ce6c2bdd6d5b44f6
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If holders appear, tell them to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: mstore(0x00, caller())
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrap-fn
  source: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  file: src/TokenWrapper.sol
  lines:
  - 45
  - 48
  has: function wrap(uint256 amount) external {
  says: wrap has no access check; it pulls the caller's underlying tokens and mints the same amount to the caller
  for:
  - evidence-2
  - justification
  - what
- id: wrap-sim
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xea598cb00000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a wrap of 0 from an arbitrary account succeeds at the block
  for:
  - evidence-2
  - justification
  - what
- id: token-name
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  fn: name()(string)
  is: gEkubo Protocol Mar/31/2026
  says: the token's name is gEkubo Protocol Mar/31/2026
  for:
  - what
- id: token-symbol
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  fn: symbol()(string)
  is: gEKUBO Mar26
  says: the token's symbol is gEKUBO Mar26
  for:
  - what
- id: underlying
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  fn: underlyingToken()(address)
  is: '0x04C46E830Bb56ce22735d5d8Fc9CB90309317d0f'
  says: the wrapped token is 0x04c4...7d0f
  for:
  - what
- id: underlying-name
  call: '0x04c46e830bb56ce22735d5d8fc9cb90309317d0f'
  fn: symbol()(string)
  is: EKUBO
  says: the wrapped token's symbol is EKUBO
  for:
  - what
- id: supply
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapper tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: held
  call: '0x04c46e830bb56ce22735d5d8fc9cb90309317d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  is: '0'
  says: the wrapper holds no EKUBO
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  is: '0'
  says: the wrapper holds no ETH
  for:
  - notes
- id: unlock
  call: '0x4338a98e9aec8f3c9becf1b160925942b90a5081'
  fn: unlockTime()(uint256)
  is: '1774915200'
  says: unwrapping opens at timestamp 1,774,915,200
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is 1,794,969,479, past the unlock time
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4338a98e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenWrapper 0x4338a98e (gEKUBO Mar26, symbol gEKUBO Mar26) wraps EKUBO 0x04c46e83 using Solady
    ERC20. Its permit calls ecrecover with all remaining gas and reverts with InvalidPermit unless the recovered
    address is the owner. It has no ERC-1271 branch. approve sets the caller''s allowance without a signature, so
    a holder with real code can still do the same act by a direct call. The contract has no owner and no setter.
    At block 26438999: totalSupply 0, it holds 0 EKUBO and 0 ETH, and unlockTime 1774915200 is before the block
    timestamp 1794969479. wrap has no access check, and a wrap of 0 from an arbitrary account succeeds, so the contract
    is dormant and anyone can start it. Rated INFORMATIONAL, liveness, PQ-19 signed-shortcut-lost, confirmed. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms permit requires ECDSA while approve survives; pinned checks establish zero supply, zero EKUBO and ETH, open wrapping and elapsed unlock time; no duplicate exists."
  claims: "d2a5dab94a63e634c9532e07eca7a5939081e7d04b3f4d4df63afc5151a805db"
related: []
---

## What happens

This gEKUBO Mar26 wrapper has no supply and holds no EKUBO at the block; any account can wrap EKUBO into it, and its unlock time has passed. Holders whose accounts take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x4338a98e9aec8f3c9becf1b160925942b90a5081#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [wrap](https://etherscan.io/address/0x4338a98e9aec8f3c9becf1b160925942b90a5081#code) is open to any account and mints one token per EKUBO deposited; totalSupply is 0.

## Reviewer notes

### Mechanism

TokenWrapper (src/TokenWrapper.sol) is Solady's ERC20 over an immutable underlying token, here EKUBO (0x04C46E830Bb56ce22735d5d8Fc9CB90309317d0f). wrap (lines 45-48) has no access check: it pulls the caller's EKUBO and mints the same amount to the caller; unwrap (lines 51-55) burns and returns EKUBO once block.timestamp reaches unlockTime (1,774,915,200), which the block's timestamp (1,794,969,479) has passed. permit (Solady ERC20 lines 389-469) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (lines 454-457). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the comparison reads the digest instead of an address and permit reverts. There is no ERC-1271 branch. approve (lines 186-208) stores the caller's allowance with no signature, so a holder with real code keeps the same act by a direct call. State at the block: totalSupply is 0, the contract holds 0 EKUBO and 0 ETH, and a wrap of 0 from an arbitrary account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (Solady ERC20 lines 389-469).
- Ruled out: a rated issue: ecrecover is called with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: wrap has no access check and a wrap from an arbitrary account succeeds at the block.
- Ruled out: a proxy or implementation: the contract has no owner or initializer; its underlying token, unlock time and name are set in its constructor and read back at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
