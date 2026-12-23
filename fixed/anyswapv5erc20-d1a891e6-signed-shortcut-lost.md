---
id: anyswapv5erc20-d1a891e6-signed-shortcut-lost
format: 2
title: anyMCB permit and transferWithPermit stop for holders with real code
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
  address: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0xd1a891e6eccb7471ebd6bc352f57150d4365db21#code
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
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
  line: 492
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
  lines:
  - 512
  - 513
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
  lines:
  - 518
  - 519
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
  lines:
  - 431
  - 433
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  file: AnyswapV5ERC20.sol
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
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: symbol()(string)
  is: anyMCB
  says: the token's symbol at the block
  for:
  - what
- id: decimals
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: decimals()(uint8)
  is: '18'
  says: the token has 18 decimals
  for:
  - what
- id: underlying
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: underlying()(address)
  is: '0x4e352cF164E64ADCBad318C3a1e222E9EBa4Ce42'
  says: the token wraps 0x4e352cf1...ce42
  for:
  - what
- id: underlying-symbol
  call: '0x4e352cf164e64adcbad318c3a1e222e9eba4ce42'
  fn: symbol()(string)
  is: MCB
  says: the wrapped token is MCB
  for:
  - what
- id: supply
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: totalSupply()(uint256)
  is: '1009999999999999'
  says: the supply at the block, about 0.001 token
  for:
  - evidence-2
  - what
- id: supply-20m
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: totalSupply()(uint256)
  is: '1009999999999999'
  at: 20000000
  says: the same supply at block 20,000,000
  for:
  - evidence-2
  - what
- id: supply-24m
  call: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  fn: totalSupply()(uint256)
  is: '1009999999999999'
  at: 24000000
  says: the same supply at block 24,000,000
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd1a891e6eccb7471ebd6bc352f57150d4365db21'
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
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the target (AnyswapV5ERC20.sol:473,492,512-519), no ERC-1271; approve and transfer stay direct, matching PQ-19."
  claims: "f6a63c707f57a2b71055d56d67bdaff1c3b3b186a35fd95366dfe1668805830c"
related: []
---

## What happens

This token wraps MCB; its supply is about 0.001 anyMCB and has not moved since block 20,000,000. A holder approves or moves tokens with an ECDSA signature, or by calling approve or transfer directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xd1a891e6eccb7471ebd6bc352f57150d4365db21#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0xd1a891e6eccb7471ebd6bc352f57150d4365db21#readContract) has about 0.001 anyMCB outstanding, unchanged since block 20,000,000.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437), transfer (533-543) and withdraw (374-376) act for msg.sender unsigned. Same code and source lines as the filed card's token, but this deployment is anyMCB over MCB, with a different state.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an unused copy: the supply is dust and has not moved since block 20,000,000, but the contract is not retired; its holder is not read here (logs), so whose is left empty.
- Ruled out: the underlying MCB held here (45,978 MCB) is far above the supply, so holders cannot redeem it all; not claimed on the card.
- Ruled out: depositWithPermit and depositWithTransferPermit check a permit on the underlying, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
