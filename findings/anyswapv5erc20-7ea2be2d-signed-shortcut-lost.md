---
id: anyswapv5erc20-7ea2be2d-signed-shortcut-lost
format: 2
title: anyUSDC permit and transferWithPermit stop for holders with real code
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
  address: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x7ea2be2df7ba6e54b1a9c70676f668455e329d29#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x6b7a87899490ece95443e979ca9485cbe7e71522'
value:
  usd: 252340
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 473
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: allowance[target][spender] = value;
  says: a valid permit sets the target's allowance for the spender
  line: 476
  for:
  - what
- id: twp-req
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 492
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  line: 499
  for:
  - what
- id: verify712
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  lines:
  - 512
  - 513
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  lines:
  - 518
  - 519
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 431
  - 433
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 533
  - 540
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  file: AnyswapV5ERC20.sol
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  lines:
  - 374
  - 376
  for:
  - what
- id: symbol
  call: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  fn: symbol()(string)
  says: the token's symbol at the block
  is: anyUSDC
  for:
  - what
- id: underlying
  call: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  fn: underlying()(address)
  says: the token wraps USDC at 0xa0b8...eb48
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  for:
  - what
- id: supply
  call: '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  fn: totalSupply()(uint256)
  says: 105,620,327.09 anyUSDC (6 decimals) are outstanding at the block
  is: '105620327090143'
  for:
  - evidence-2
  - what
- id: backing
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7ea2be2df7ba6e54b1a9c70676f668455e329d29'
  says: the token holds 251,405.11 USDC
  is: '251405110735'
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
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the target (AnyswapV5ERC20.sol:473,492,512-519); approve/transfer stay direct; no ERC-1271 path in source."
  claims: "810e6846bf91bcc284a06f86f09e7cd4e450eb824f5c10a465632954241bf8ad"
- who: "skylenet:T-01a261d8-951e-7455-83c4-6ac6612d6e80, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: corrected supply 105,620,327.09 anyUSDC = totalSupply 105620327090143 at 6 decimals; permit and transferWithPermit need ecrecover == target, approve and transfer stay direct"
  claims: "e2327507c09b3415284b1c9c76024ca4279f3ff7fd0dad454ee029b3448bf8a2"
related: []
---

## What happens

This token wraps USDC: 105,620,327.09 anyUSDC are outstanding and it holds 251,405.11 USDC. A holder approves or moves tokens by ECDSA signature, or by calling approve, transfer or withdraw directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x7ea2be2df7ba6e54b1a9c70676f668455e329d29#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x7ea2be2df7ba6e54b1a9c70676f668455e329d29#readContract) has 105,620,327.09 anyUSDC outstanding and holds 251,405.11 USDC.

## Reviewer notes

### Mechanism

permit (lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve, transfer and withdraw act for msg.sender unsigned. Same source lines as the parent card's anySCLP; this deployment is anyUSDC over USDC, with its own supply and backing.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: who holds the supply: not read; no claim is made about whose money it is.
- Ruled out: depositWithPermit checks a permit on the underlying USDC, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: a second reading corrected the outstanding supply from 105,620.33 to 105,620,327.09 anyUSDC (the token has 6 decimals).
