---
id: anyswapv6erc20-ee976235-signed-shortcut-lost
format: 2
title: anyUSDT permit and transferWithPermit stop for holders with real code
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
  address: '0xee9762352f63f4387af40d58291612067727457d'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xee9762352f63f4387af40d58291612067727457d#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x7782046601e7b9b05ca55a3899780ce6ee6b8b2b'
value:
  usd: 537462
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0xee9762352f63f4387af40d58291612067727457d'
  fn: name()(string)
  is: Tether USD
  says: the token's name at the block
  for:
  - what
- id: underlying
  call: '0xee9762352f63f4387af40d58291612067727457d'
  fn: underlying()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the token wraps the USDT contract
  for:
  - what
- id: supply
  call: '0xee9762352f63f4387af40d58291612067727457d'
  fn: totalSupply()(uint256)
  is: '2572176422'
  says: the supply at the block
  for:
  - what
- id: supply-before
  call: '0xee9762352f63f4387af40d58291612067727457d'
  fn: totalSupply()(uint256)
  is: '2572176422'
  at: 25790000
  says: the supply was the same over 90 days earlier
  for:
  - what
- id: permit-req
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  line: 446
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  line: 465
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  lines:
  - 485
  - 486
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  lines:
  - 495
  - 496
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - what
- id: approve-direct
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  line: 406
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  line: 510
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0xee9762352f63f4387af40d58291612067727457d'
  file: AnyswapV6ERC20.sol
  line: 348
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: no-1271
  bytecode: '0xee9762352f63f4387af40d58291612067727457d'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:446,465,485); direct approve (406) and transfer (510) remain; no ERC-1271 selector; fits PQ-19."
  claims: "59113dc24dfbeec5d5e20947a4a33971510a6d9e40ee0d3f1cb15784cb144371"
related: []
---

## What happens

This token wraps Tether USD one for one; its supply has not moved for over 90 days. A holder approves or moves tokens by ECDSA signature, or by calling approve, transfer or withdraw itself. A holder whose account takes real code loses only the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xee9762352f63f4387af40d58291612067727457d#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 434-451) and transferWithPermit (453-477) hash a typed struct with the target's nonce and require verifyEIP712 or verifyPersonalSign (479-497) to pass. Both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (404-410), transfer (505-515) and withdraw (343-353) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the address is not a proxy and has no upgrade function; the vault can change minters and the vault, not the permit check.
- Ruled out: other copies: the parent card (anySLEEPEE, a different token with a different supply) is a different deployment; this card reads this address's own token, underlying, supply and holdings.
- Ruled out: who holds the supply and whose money the held USDT is: only event logs show it, so whose is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
