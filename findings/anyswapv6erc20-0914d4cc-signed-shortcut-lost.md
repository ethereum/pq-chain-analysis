---
id: anyswapv6erc20-0914d4cc-signed-shortcut-lost
format: 2
title: anyLDO permit and transferWithPermit stop for holders with real code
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
  address: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 20803
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  line: 434
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  line: 453
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  lines:
  - 473
  - 474
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  lines:
  - 483
  - 484
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  lines:
  - 392
  - 394
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  lines:
  - 493
  - 499
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  file: AnyswapV6ERC20.sol
  lines:
  - 311
  - 313
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: anyone can deposit the underlying and mint the same amount to themselves
  for:
  - what
- id: symbol
  call: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  fn: symbol()(string)
  is: anyLDO
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  fn: underlying()(address)
  is: '0x5A98FcBEA516Cf06857215779Fd812CA3beF1B32'
  says: the token wraps the LDO token
  for:
  - what
- id: supply
  call: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyLDO is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-15m
  call: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  fn: totalSupply()(uint256)
  is: '0'
  at: 15000000
  says: the supply was zero at block 15,000,000
  for:
  - evidence-2
  - what
- id: supply-20m
  call: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: the supply was zero at block 20,000,000
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf'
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:434,453,473-484) while approve/transfer (392-394,493-499) stay open; no ERC-1271; PQ-19 fits."
  claims: "0c5aa06153ad430bc57c928d5730233bc4f532e647f4fb7b8717fbed43b4f0ce"
related: []
---

## What happens

This token wraps LDO one for one, and no anyLDO is outstanding at the block. A holder would sign permit or transferWithPermit with ECDSA, or call approve or transfer itself. A holder whose account takes real code would lose only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x0914d4ccc4154ca864637b0b653bc5fd5e1d3ecf) has a total supply of zero, and held none at blocks 15,000,000 and 20,000,000.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 422-439) and transferWithPermit (lines 441-465) require verifyEIP712 or verifyPersonalSign (lines 467-485) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (lines 392-394) and transfer (lines 493-499) act for msg.sender with no signature, so the same acts stay open by a direct call. At the block the supply is zero, so no holder is affected today; deposit by anyone, or mint by the vault's minters, would create holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the address is not upgradeable; the vault can change minters and the vault, not the permit check.
- Ruled out: the LDO this contract holds: no check shows whose it is, so the card names no owner of it.
- Ruled out: the other addresses with this code: each has its own token and holders; this card is about anyLDO alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
