---
id: anyswapv6erc20-e6d9c0ac-signed-shortcut-lost
format: 2
title: anyFUSE permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0xe95fd76cf16008c12ff3b3a937cb16cd9cc20284'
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
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  line: 474
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  line: 493
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  lines:
  - 513
  - 514
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  lines:
  - 523
  - 524
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  lines:
  - 432
  - 434
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  file: AnyswapV6ERC20.sol
  lines:
  - 533
  - 540
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  fn: symbol()(string)
  is: anyFUSE
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  fn: underlying()(address)
  is: '0x970B9bB2C0444F5E81e9d0eFb84C8ccdcdcAf84d'
  says: the token wraps 0x970b9bb2…f84d
  for:
  - what
- id: underlying-symbol
  call: '0x970b9bb2c0444f5e81e9d0efb84c8ccdcdcaf84d'
  fn: symbol()(string)
  is: FUSE
  says: the wrapped token is FUSE
  for:
  - what
- id: supply
  call: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  fn: totalSupply()(uint256)
  is: '10148320591972641727886'
  says: about 10,148 anyFUSE are outstanding at the block
  for:
  - what
- id: supply-18m
  call: '0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a'
  fn: totalSupply()(uint256)
  is: '10148320591972641727886'
  at: 18000000
  says: the supply was the same at block 18,000,000
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:474,493,513-514); no ERC-1271 path; approve/transfer stay direct."
  claims: "b8efe8911e95a4817c3da20cfb6af3670712fa0538c8e1fdba6d2a2d9d00f134"
related: []
---

## What happens

This token wraps FUSE one for one; 10,148 anyFUSE are outstanding and the supply has not moved since block 18,000,000. Holders approve or move tokens by ECDSA signature, or by calling approve or transfer themselves. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xe6d9c0acf30194e2a5ae9c1c8342ac49e98a4b0a#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 462-479) and transferWithPermit (481-505) require verifyEIP712 or verifyPersonalSign (507-525) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (432-438) and transfer (533-543) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the address is not a proxy and not upgradeable; the vault changes minters and the vault, not the permit check.
- Ruled out: the 136 other addresses running this code: each has its own token and holders and is its own row; this card is about anyFUSE alone, whose name, underlying and supply differ from the family's first card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
