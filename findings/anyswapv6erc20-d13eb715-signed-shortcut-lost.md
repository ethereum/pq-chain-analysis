---
id: anyswapv6erc20-d13eb715-signed-shortcut-lost
format: 2
title: anyBUSD permit and transferWithPermit stop for holders with real code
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
  address: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xd13eb71515dc48a8a367d12f844e5737bab415df#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0xe95fd76cf16008c12ff3b3a937cb16cd9cc20284'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  fn: name()(string)
  is: Binance USD
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  fn: totalSupply()(uint256)
  is: '37541420000000000000000'
  says: 37,541.42 tokens are outstanding at the block
  for:
  - what
- id: supply-old
  call: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  fn: totalSupply()(uint256)
  is: '37541420000000000000000'
  at: 24000000
  says: the supply was the same at block 24,000,000
  for:
  - what
- id: permit-req
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  line: 462
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  line: 481
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  lines:
  - 501
  - 502
  has: return (signer != address(0) && signer == target);
  says: the check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  lines:
  - 420
  - 422
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  lines:
  - 521
  - 526
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
  file: AnyswapV6ERC20.sol
  lines:
  - 363
  - 364
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: no-1271
  bytecode: '0xd13eb71515dc48a8a367d12f844e5737bab415df'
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
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the holder (AnyswapV6ERC20.sol:462,481,501-502); approve and transfer work directly; no ERC-1271 in code or source."
  claims: "6af6652aed8987bc214d29701cf9ea49652512e29728c78acf5939f76120cf1b"
related: []
---

## What happens

anyBUSD has 37,541 tokens outstanding, unchanged since block 24,000,000. permit and transferWithPermit accept only an ECDSA signature that recovers the holder; approve, transfer and withdraw work by a direct call. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xd13eb71515dc48a8a367d12f844e5737bab415df#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 450-467) and transferWithPermit (lines 469-493) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 495-513) to pass. Both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (lines 420-425), transfer (lines 521-530) and withdraw (lines 363-365) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: other copies of this code: each has its own token and holders; this card is about anyBUSD only. Who holds the supply is not read by any check, so whose money it is stays unstated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
