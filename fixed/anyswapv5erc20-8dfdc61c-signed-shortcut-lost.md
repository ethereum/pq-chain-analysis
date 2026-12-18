---
id: anyswapv5erc20-8dfdc61c-signed-shortcut-lost
format: 2
title: anyLINK permit stops for holders whose accounts take real code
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
  address: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 399083
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  line: 481
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  line: 500
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  lines:
  - 520
  - 521
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  lines:
  - 526
  - 527
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  lines:
  - 439
  - 441
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  file: AnyswapV5ERC20.sol
  lines:
  - 541
  - 546
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: underlying
  call: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  fn: underlying()(address)
  is: '0x514910771AF9Ca656af840dff83E8264EcF986CA'
  says: the token wraps the LINK token
  for:
  - what
- id: supply
  call: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  fn: totalSupply()(uint256)
  is: '3883630000000000000000'
  says: 3,883.63 anyLINK are outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-before
  call: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  fn: totalSupply()(uint256)
  is: '3883630000000000000000'
  at: 25790999
  says: the same supply about 90 days earlier
  for:
  - what
- id: link-bal
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  is: '43514363221735106140214'
  says: the token holds 43,514.36 LINK
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:481,500,520,526); approve/transfer stay direct; no ERC-1271; fits PQ-19."
  claims: "c746091369797c25d4c356464dd6ffd2761b6e5269fd5d094e6b3c114325c17e"
related: []
---

## What happens

This token wraps LINK and has 3,883.63 anyLINK outstanding, unchanged since at least block 25,790,999. A holder approves or moves tokens by ECDSA signature, or by calling approve or transfer. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59#readContract) has 3,883.63 anyLINK outstanding and holds 43,514.36 LINK.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 469-486) and transferWithPermit (488-509) require verifyEIP712 or verifyPersonalSign (514-528): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (439-445), transfer (541-551) and withdraw (382-384) act for msg.sender unsigned. Not upgradeable; vault and only minter is a contract at 0x765277ee...9c61.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an unused copy: no holder list was read; the supply is nonzero and the token holds LINK, so holders can still withdraw; who they are is not established.
- Ruled out: a proxy or upgrade: none read; the token is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
