---
id: anyswapv6erc20-ea928a8d-signed-shortcut-lost
format: 2
title: anyUSDC permit and transferWithPermit stop for holders with real code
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
  address: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xea928a8d09e11c66e074fbf2f6804e19821f438d#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x7782046601e7b9b05ca55a3899780ce6ee6b8b2b'
value:
  usd: 43285
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve, transfer or withdraw directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  fn: name()(string)
  is: USD Coin
  says: the token's name at the block
  for:
  - what
- id: symbol
  call: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  fn: symbol()(string)
  is: anyUSDC
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  fn: underlying()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the token wraps USDC
  for:
  - what
- id: supply
  call: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  fn: totalSupply()(uint256)
  is: '59829868'
  says: 59.83 anyUSDC (6 decimals) are outstanding at the block
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  is: '43295967910'
  says: the token holds 43,296 USDC
  for:
  - what
- id: permit-req
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  line: 446
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the named target
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  line: 465
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the named target
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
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
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  lines:
  - 495
  - 496
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  lines:
  - 404
  - 406
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  lines:
  - 505
  - 510
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-direct
  source: '0xea928a8d09e11c66e074fbf2f6804e19821f438d'
  file: AnyswapV6ERC20.sol
  lines:
  - 347
  - 349
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:446,465,485-486,495-496); approve/transfer/withdraw stay direct; no ERC-1271 path, no duplicate."
  claims: "953a529a7de1f520e139cdf65596dade5037c8c98cf6cfdcf0d5d081a25da8e9"
related: []
---

## What happens

This token wraps USDC one for one and has 59.83 anyUSDC outstanding, with 43,296 USDC held. permit and transferWithPermit accept only an ECDSA signature that recovers the named holder. A holder whose account takes real code loses those paths but can still call approve, transfer or withdraw.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xea928a8d09e11c66e074fbf2f6804e19821f438d#code) require ecrecover to return the named holder.
- [approve and transfer](https://etherscan.io/address/0xea928a8d09e11c66e074fbf2f6804e19821f438d#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol line 446) and transferWithPermit (line 465) require verifyEIP712 or verifyPersonalSign (lines 485-486, 495-496), which call ecrecover and require a non-zero result equal to the named target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve, transfer and withdraw act for msg.sender with no signature. This address's own state differs from the parent card's anySLEEPEE: it is anyUSDC over USDC, with 59.83 outstanding and 43,296 USDC held. The tool reads the same fault from the deployed source; the runtime bytecode is not byte-identical to the parent's.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verifiers call only ecrecover and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: recent use: the 90-day call count and who holds the supply are not read here; the 59.83 outstanding and 43,296 USDC held stand regardless.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
