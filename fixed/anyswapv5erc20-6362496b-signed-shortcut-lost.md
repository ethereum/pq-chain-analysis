---
id: anyswapv5erc20-6362496b-signed-shortcut-lost
format: 2
title: anyANKR permit and transferWithPermit stop for holders with real code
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
  address: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x6362496bef53458b20548a35a2101214ee2be3e0#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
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
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  line: 477
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  line: 496
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  lines:
  - 516
  - 517
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  lines:
  - 522
  - 523
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  lines:
  - 435
  - 437
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  lines:
  - 537
  - 542
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  file: AnyswapV5ERC20.sol
  lines:
  - 378
  - 379
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: underlying
  call: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  fn: underlying()(address)
  is: '0x8290333ceF9e6D528dD5618Fb97a76f268f3EDD4'
  says: the token wraps 0x82903...EDD4
  for:
  - what
- id: supply
  call: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyANKR is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-14m
  call: '0x6362496bef53458b20548a35a2101214ee2be3e0'
  fn: totalSupply()(uint256)
  at: 14000000
  is: '1000000000000000000000000'
  says: 1,000,000 anyANKR were outstanding at block 14,000,000
  for:
  - evidence-2
- id: backing
  call: '0x8290333cef9e6d528dd5618fb97a76f268f3edd4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6362496bef53458b20548a35a2101214ee2be3e0'
  is: '2726710776600980440367248'
  says: the token holds 2,726,710.78 ANKR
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (AnyswapV5ERC20.sol:477,496) require ecrecover to equal the target; approve/transfer (435,537) stay direct, so PQ-19 fits and no ERC-1271 path exists."
  claims: "25ca45a5ee13da23c6c6fb435d6728bc0007e45af1702d17e3f0a02d808bd123"
related: []
---

## What happens

This token wraps ANKR and has no supply: nobody holds anyANKR. It holds 2.7 million ANKR. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x6362496bef53458b20548a35a2101214ee2be3e0#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x6362496bef53458b20548a35a2101214ee2be3e0#readContract) has zero anyANKR outstanding at the block; its supply was 1,000,000 anyANKR at block 14,000,000.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 465-482) and transferWithPermit (484-508) require verifyEIP712 or verifyPersonalSign (510-524): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (435-440), transfer (537-545) and withdraw (374-380) act for msg.sender unsigned. This address runs the same code as the filed anySCLP token (same code hash 0x7ef211a7...38c8 in the dossier) but its own state differs: name Ankr Network, symbol anyANKR, underlying ANKR, no supply, and 2.7 million ANKR held.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; the tool reads it as not upgradeable.
- Ruled out: depositWithPermit paths check a permit on the underlying token, not here.
- Ruled out: who could mint new anyANKR (the vault and only listed minter is a contract): not read; the notice applies to any future holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
