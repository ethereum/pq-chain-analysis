---
id: anyswapv5erc20-f751575e-signed-shortcut-lost
format: 2
title: anyTUSD permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve, transfer and withdraw
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0xf751575ed3390f6c02b4358f9e165e7b44877032#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 1868
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve, transfer or withdraw directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 477
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 496
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  lines:
  - 516
  - 517
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  lines:
  - 522
  - 523
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 435
  - 437
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 537
  - 542
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  file: AnyswapV5ERC20.sol
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  lines:
  - 378
  - 379
  for:
  - action
  - what
- id: name
  call: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  fn: name()(string)
  is: TrueUSD
  says: the token's name at the block
  for:
  - what
- id: decimals
  call: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - what
- id: underlying
  call: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  fn: underlying()(address)
  is: '0x0000000000085d4780B73119b644AE5ecd22b376'
  says: the token wraps 0x0000000000085d47...b376
  for:
  - what
- id: underlying-symbol
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: symbol()(string)
  is: TUSD
  says: the wrapped token is TUSD
  for:
  - what
- id: supply
  call: '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  fn: totalSupply()(uint256)
  is: '131120600000000000'
  says: 0.1311 anyTUSD are outstanding at the block
  for:
  - evidence-2
  - what
- id: backing
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf751575ed3390f6c02b4358f9e165e7b44877032'
  is: '1870191370494866976612'
  says: the token holds 1,870.19 TUSD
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:477,496,516-523) while approve/transfer/withdraw act directly; no ERC-1271 path; matches PQ-19"
  claims: "07e47b4e350d88c2f83a5dd2ed423b0b8c859d772f95cac3df8ba798a4051c9c"
related: []
---

## What happens

This token wraps TUSD: 0.1311 anyTUSD is outstanding and it holds about 1,870 TUSD. Holders approve, move or withdraw by direct call, or by ECDSA signature through permit and transferWithPermit. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xf751575ed3390f6c02b4358f9e165e7b44877032#code) need ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0xf751575ed3390f6c02b4358f9e165e7b44877032#readContract) holds TUSD backing its anyTUSD supply.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 465-482) and transferWithPermit (484-508) require verifyEIP712 or verifyPersonalSign (510-524): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (435-441), transfer (537-545) and withdraw (374-380) act for msg.sender with no signature. Same code as the filed anySCLP card (136 addresses); this deployment is anyTUSD over TUSD with its own state.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: holders: no check here shows who holds the 0.1311 anyTUSD (needs logs), so whose money it is stays unstated.
- Ruled out: depositWithPermit and depositWithTransferPermit (337-346) check a permit on TUSD, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
