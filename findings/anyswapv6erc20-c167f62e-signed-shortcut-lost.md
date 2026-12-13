---
id: anyswapv6erc20-c167f62e-signed-shortcut-lost
format: 2
title: anyAPE signed approvals stop for holders whose accounts take real code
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
  address: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xc167f62e93775acadeb3d2b0940bce560171fdf3#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 6799
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: name()(string)
  is: ApeCoin
  says: the token's name
  for:
  - what
- id: symbol
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: symbol()(string)
  is: anyAPE
  says: the token's symbol
  for:
  - what
- id: underlying
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: underlying()(address)
  is: '0x4d224452801ACEd8B2F0aebE155379bb5D594381'
  says: the token wraps the ApeCoin contract 0x4d22...4381
  for:
  - what
- id: supply
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: totalSupply()(uint256)
  is: '3380000000000000000'
  says: 3.38 anyAPE are outstanding at the block
  for:
  - what
- id: supply-old
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: totalSupply()(uint256)
  is: '3380000000000000000'
  at: 20000000
  says: the same supply at block 20,000,000
  for:
  - what
- id: supply-older
  call: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  fn: totalSupply()(uint256)
  is: '3380000000000000000'
  at: 24000000
  says: the same supply at block 24,000,000
  for:
  - what
- id: permit-req
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  line: 454
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the same
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  lines:
  - 493
  - 494
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  lines:
  - 503
  - 504
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  line: 414
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  line: 518
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  file: AnyswapV6ERC20.sol
  line: 356
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: no-1271
  bytecode: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc167f62e93775acadeb3d2b0940bce560171fdf3'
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:454,473,493,503); approve/transfer/withdraw stay direct (414,518,356); no ERC-1271 selector."
  claims: "6fc8162de2f1994b797f4ccab1beb50d30e875a82a726c90e0c18bcc8c923cc8"
related: []
---

## What happens

This token wraps ApeCoin one for one; its supply of 3.38 anyAPE has not changed since block 20,000,000. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw itself. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xc167f62e93775acadeb3d2b0940bce560171fdf3#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 442-458) and transferWithPermit (lines 461-485) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 487-505) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (line 412), transfer (line 518) and withdraw (line 356) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: not upgradeable per the tool; the vault (mpc) can change minters and the vault, not the permit check.
- Ruled out: holders: not read (needs logs), so whose money it is is not stated; the contract holds more ApeCoin than the supply and the reason is not established.
- Ruled out: the parent card (anySLEEPEE, 0xb725...95e5) is a different token with a different holder; this card is about anyAPE alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
