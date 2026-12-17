---
id: rainvestingv2-de46cf01-vesting-signer
format: 2
title: RainVestingV2 adds beneficiaries of any amount on one fixed ECDSA key
status: candidate
severity: MEDIUM
justification: A forged fixed signer adds any allocation and claims the pool; the owner can withdraw the tokens and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xde46cf01561b68b4df4f32502768af47240dddde"
  name: "RainVestingV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde46cf01561b68b4df4f32502768af47240dddde#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe7263d72d8526fe0f7de896bed0b2c3c329436f4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the tokens and redeploy with a post-quantum check of the signer.
evidence_level: source
checks:
- id: immutable
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  line: 26
  has: "address public immutable cSigner;"
  says: "the signer is fixed at deployment"
  for: [justification, evidence-2]
- id: recover
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  line: 85
  has: "ecrecover(digest, v, r, s) == cSigner,"
  says: "adding a beneficiary needs an ecrecover match with the signer"
  for: [what, evidence-1, justification]
- id: amount
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  line: 98
  has: "tokenAmounts[_beneficiary] = _tokenAmount;"
  says: "the signed amount becomes the beneficiary allocation"
  for: [what, evidence-1]
- id: pay
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  line: 151
  has: "token.safeTransfer(_beneficiary, _amount);"
  says: "claims pay from the pool"
  for: [what]
- id: withdraw
  source: "0xde46cf01561b68b4df4f32502768af47240dddde"
  file: "/contracts/RainVestingV2.sol"
  line: 156
  has: "function withdraw(IERC20 _token) external onlyOwner {"
  says: "the owner can withdraw the tokens"
  for: [justification, action]
- id: signer
  call: "0xde46cf01561b68b4df4f32502768af47240dddde"
  fn: cSigner()(address)
  is: "0x5ec051e90ab59e678d00aca791286362106c606e"
  says: "the fixed signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0x5ec051e90ab59e678d00aca791286362106c606e"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0xde46cf01561b68b4df4f32502768af47240dddde"
  fn: owner()(address)
  is: "0xe7263d72d8526fe0f7de896bed0b2c3c329436f4"
  says: "the owner"
  for: [action, notes]
- id: owner-code
  code: "0xe7263d72d8526fe0f7de896bed0b2c3c329436f4"
  is: empty
  says: "the owner is an account without code"
  for: [notes]
- id: token
  call: "0xde46cf01561b68b4df4f32502768af47240dddde"
  fn: token()(address)
  is: "0x71fc1f555a39e0b698653ab0b475488ec3c34d57"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0x71fc1f555a39e0b698653ab0b475488ec3c34d57"
  fn: balanceOf(address)(uint256)
  args: ["0xde46cf01561b68b4df4f32502768af47240dddde"]
  is: 1119016754372427983539103
  says: "the contract holds 1,119,016.754372 RAIN"
  for: [what, notes]
- id: symbol
  call: "0x71fc1f555a39e0b698653ab0b475488ec3c34d57"
  fn: symbol()(string)
  is: "RAIN"
  says: "the token symbol"
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related:
- rainvestingv2-de46cf01-fixed-signer
---

## What happens

Anyone adds a beneficiary with an allocation signed by one key fixed at deployment, checked with ecrecover. A quantum attacker with that key adds itself for any amount and claims the pool (1,119,016.754372 RAIN) as it vests.

## Evidence

- [addBeneficiary](https://etherscan.io/address/0xde46cf01561b68b4df4f32502768af47240dddde#code) stores the signed _tokenAmount for _beneficiary after ecrecover equals cSigner; claimTokens pays it from the pool.
- [cSigner](https://etherscan.io/address/0x5ec051e90ab59e678d00aca791286362106c606e) 0x5ec051e9 is immutable and has no code.

## Reviewer notes

### Mechanism

addBeneficiary(_beneficiary, _tokenAmount, v, r, s) (lines 64-99) has no caller check: it builds an EIP-712 digest of (beneficiary, amount), requires ecrecover to equal the immutable cSigner (line 85) and stores the amount (line 98). claimTokens pays the vested share of that amount through release (line 151); no total of allocations is checked against the balance. The signer cannot be changed at all; the owner can withdraw any token (line 156).

### Checks

- eth_getCode at block 26,641,000: 4,668 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0xe7263d72d8526fe0f7de896bed0b2c3c329436f4
- Sourcify/Blockscout/Routescan for 0xde46cf01561b68b4df4f32502768af47240dddde: verified, name RainVestingV2
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: cSigner 0x5ec051e90ab59e678d00aca791286362106c606e (no code), owner 0xe7263d72d8526fe0f7de896bed0b2c3c329436f4 (no code), token 0x71fc1f555a39e0b698653ab0b475488ec3c34d57 (RAIN), 1,119,016.754372 held (not priced, so value.usd reads 0).
- Ruled out: an ERC-1271 or other scheme; ecrecover only.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
