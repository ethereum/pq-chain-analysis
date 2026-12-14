---
id: uniswapv2erc20-4229cdac-signed-shortcut-lost
format: 2
title: satan token holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  name: UniswapV2ERC20
  code: verified
  code_url: https://etherscan.io/address/0x4229cdaced087ec741451643116dd355e7bd42e4#code
  copies: 9
  family: 2650455beb88f5b67422c53c0692e690
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell satan holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: source
checks:
- id: name
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: name()(string)
  args: []
  is: I am Satan, The Goat
  says: the token's name is I am Satan, The Goat
  for:
  - what
- id: symbol
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: symbol()(string)
  args: []
  is: satan
  says: the token's symbol is satan
  for:
  - what
- id: decimals
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: supply
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the supply is 1e27 base units, one billion tokens of 18 decimals
  for:
  - what
- id: bal-zero
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds none of the supply
  for:
  - notes
- id: bal-dead
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '0'
  says: 0xdead holds none of the supply
  for:
  - notes
- id: bal-self
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4229cdaced087ec741451643116dd355e7bd42e4'
  is: '0'
  says: the token holds none of its own supply
  for:
  - notes
- id: domain
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x0bb0ea7a8e46b67c618c75d427f3e157085d055cb9885ec5da963e9d13c6bfc5'
  says: the stored domain separator is the EIP-712 domain over I am Satan, The Goat, version 1, chain 1 and this
    address
  for:
  - notes
- id: mint-once
  source: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  file: UniswapV2ERC20.sol
  lines:
  - 1093
  - 1094
  has: _mint(to, totalSupply_);
  says: the constructor mints the whole supply once to the address passed in
  for:
  - notes
- id: recover
  source: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  file: UniswapV2ERC20.sol
  line: 1147
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  file: UniswapV2ERC20.sol
  line: 1148
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNATURE");
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  file: UniswapV2ERC20.sol
  lines:
  - 1120
  - 1121
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: INVALID_SIGNATURE
  says: a permit whose signature does not recover to the named owner reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: approve
  call: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: pragma
  source: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  file: UniswapV2ERC20.sol
  line: 2
  has: pragma solidity =0.5.17;
  says: the code is compiled with Solidity 0.5.17, whose ecrecover forwards the remaining gas
  for:
  - notes
- id: no-mint
  bytecode: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  has: 40c10f19
  absent: true
  says: the code holds no public mint(address,uint256) selector
  for:
  - notes
- id: impl-slot
  storage: '0x4229cdaced087ec741451643116dd355e7bd42e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4229cdac, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniswapV2ERC20 at 0x4229cdac is the token "I am Satan, The Goat" (satan). It has a supply of
    1e27 base units, none of it at the zero address, 0xdead or the token itself. permit (lines 1138-1150) recovers
    the signer with ecrecover and requires the result to be non-zero and equal to the owner named in the call. There
    is no ERC-1271 route: neither 0x1626ba7e nor 0x20c13b0b is in the code. approve (lines 1120-1123) sets the same
    allowance by a direct call. Nobody can change the code: it is not upgradeable, its EIP-1967 slot is empty, it
    has no owner and no public mint. The path is live at block 26438999. Rated INFORMATIONAL PQ-19 (was LOW): a
    migration notice, because holders whose accounts take real code lose permit and keep approve. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms live permit requires owner recovery while approve remains direct; pinned-block checks support token and domain claims, and no duplicate is listed."
  claims: "6d8b5024180759df10826656a5f29ff919967225dd87f761433cb81c546d725e"
related: []
---

## What happens

The token "I am Satan, The Goat" (satan), with a supply of one billion, accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0x4229cdaced087ec741451643116dd355e7bd42e4#code) recovers the signer with ecrecover and reverts unless it equals the owner; nothing asks the owner's account.
- [approve](https://etherscan.io/address/0x4229cdaced087ec741451643116dd355e7bd42e4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

UniswapV2ERC20 (UniswapV2ERC20.sol, lines 1054-1151) is the code at this address. The constructor stores an EIP-712 DOMAIN_SEPARATOR over the token name, version 1, the chain id and this address, and mints the whole supply once to the address passed in (lines 1072-1095); _mint is internal and the code has no public mint. permit (lines 1138-1150) checks the deadline, takes nonces[owner]++, builds the digest, recovers it with ecrecover (line 1147) and requires a non-zero recovered address equal to the owner named in the call (line 1148), then sets that owner's allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts with INVALID_SIGNATURE. approve (lines 1120-1123) sets the caller's own allowance with no signature, so the same act stays open by a direct call. At the block the token has name "I am Satan, The Goat", symbol satan, 18 decimals, a supply of 1e27 base units, none of it at the zero address, 0xdead or the token itself, and a DOMAIN_SEPARATOR equal to the EIP-712 domain over its name, version 1, chain 1 and this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit calls ecrecover directly (line 1147).
- Ruled out: an implementation used only by proxies: the address has its own initialized state (a supply of 1e27 and a domain separator over its own address), and its EIP-1967 implementation slot is empty.
- Ruled out: a closed path: the supply sits outside the zero address, 0xdead and the token itself, so holders can still sign permits.
- Ruled out: a stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly.
- Ruled out: a failure with nobody migrating: the recovery is Solidity 0.5.17's ecrecover with the remaining gas, not a fixed amount.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
