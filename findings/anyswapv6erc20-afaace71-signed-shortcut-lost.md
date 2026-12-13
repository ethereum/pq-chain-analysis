---
id: anyswapv6erc20-afaace71-signed-shortcut-lost
format: 2
title: anyDEP permit and transferWithPermit stop for holders with real code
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
  address: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xafaace7138ab3c2bcb2db4264f8312e1bbb80653#code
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
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 442
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 461
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 482
  has: return (signer != address(0) && signer == target);
  says: the typed-data check requires a non-zero recovered signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 492
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also requires the recovered signer to equal the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 402
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 506
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  file: AnyswapV6ERC20.sol
  line: 320
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes the caller's underlying token and mints the same amount
  for:
  - what
- id: underlying
  call: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  fn: underlying()(address)
  is: '0x1A3496C18d558bd9C6C8f609E1B129f67AB08163'
  says: the token wraps DEP at 0x1a3496c1…8163
  for:
  - what
- id: supply
  call: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyDEP is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-15m
  call: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  fn: totalSupply()(uint256)
  is: '0'
  at: 15000000
  says: the supply was zero at block 15,000,000
  for:
  - evidence-2
  - what
- id: supply-20m
  call: '0xafaace7138ab3c2bcb2db4264f8312e1bbb80653'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: the supply was zero at block 20,000,000
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover to equal the target (AnyswapV6ERC20.sol:442,461,482,492) while approve/transfer stay direct; no ERC-1271 path in source."
  claims: "a6b7bc2db334d2c58c2d270f81e7c715d29cb4ff088a09c2b8b0ccdeeaef4987"
related: []
---

## What happens

This token wraps DEP one for one, and no anyDEP is outstanding at the block. A holder approves or moves tokens with an ECDSA signature, or by calling approve or transfer itself. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xafaace7138ab3c2bcb2db4264f8312e1bbb80653#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0xafaace7138ab3c2bcb2db4264f8312e1bbb80653#readContract) has a total supply of zero at the block, and had at two earlier blocks.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol line 442) and transferWithPermit (line 461) require verifyEIP712 or verifyPersonalSign (lines 482, 492) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance (line 445) or move the target's balance (line 468). Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (line 402), transfer (line 506) and withdraw (line 344) act for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the address is not upgradeable; the vault can change minters and itself, not the permit check.
- Ruled out: the parent card's anySLEEPEE token (0xb7250314...): this address is a different token (DEAPCOIN, anyDEP, wrapping DEP) with its own state, and its supply is zero where the parent's is 1,000.
- Ruled out: unused today: the vault is a minter and can mint, so the signed paths apply to any holder it creates; the token also holds DEP deposited earlier, which the card does not price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
