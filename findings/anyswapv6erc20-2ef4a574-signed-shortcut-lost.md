---
id: anyswapv6erc20-2ef4a574-signed-shortcut-lost
format: 2
title: anySWASH permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 474
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the same recovery
  line: 493
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  lines:
  - 500
  - 501
  for:
  - what
- id: verify712
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires the target
  lines:
  - 513
  - 514
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check recovers with ecrecover and requires the target
  lines:
  - 523
  - 524
  for:
  - justification
  - what
- id: approve-direct
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 432
  - 434
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 533
  - 540
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  file: AnyswapV6ERC20.sol
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens with no signature
  lines:
  - 375
  - 377
  for:
  - notes
- id: symbol
  call: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  fn: symbol()(string)
  is: anySWASH
  says: the token's symbol at the block
  for:
  - what
- id: supply
  call: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is outstanding at the block
  for:
  - what
- id: supply-2023
  call: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is outstanding at block 15000000
  at: 15000000
  for:
  - what
- id: supply-2024
  call: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is outstanding at block 20000000
  at: 20000000
  for:
  - what
- id: no-1271
  bytecode: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the target (AnyswapV6ERC20.sol:474,493,513-524) while approve and transfer need no signature; no ERC-1271; no other card."
  claims: "c526d56cce7198b9cdc619ccb8b5da26dbac4ae15685f3e2d84c555d9fa18c75"
related: []
---

## What happens

This anySWASH token lets a holder approve or move tokens by ECDSA signature, or by calling approve or transfer itself. A holder whose account takes real code loses only the signed paths. No token is outstanding at the block, and none was in 2023 or 2024.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x2ef4a574b72e1f555185afa8a09c6d1a8ac4025c#code) require ecrecover to return the named holder; approve and transfer need no signature.

## Reviewer notes

### Mechanism

permit (lines 462-479) and transferWithPermit (481-505) require verifyEIP712 or verifyPersonalSign (507-525); both call ecrecover and require a non-zero result equal to the target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve, transfer and withdraw act for msg.sender with no signature. Supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade of the permit check: the tool reads no proxy and the address is not upgradeable.
- Ruled out: the parent card's token: this address is anySWASH with zero supply, a different deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
