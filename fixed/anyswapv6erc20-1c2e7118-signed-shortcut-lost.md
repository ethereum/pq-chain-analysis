---
id: anyswapv6erc20-1c2e7118-signed-shortcut-lost
format: 2
title: anyVSP permit and transferWithPermit stop for holders with real code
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
  address: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x1c2e7118591ec1b6122e4fe3d645706a9747b10e#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell any holder whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 470
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 489
  for:
  - what
- id: verify712
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  lines:
  - 509
  - 510
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  lines:
  - 519
  - 520
  for:
  - what
- id: approve-direct
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  lines:
  - 428
  - 430
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  file: AnyswapV6ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  lines:
  - 529
  - 534
  for:
  - action
  - justification
  - what
- id: symbol
  call: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  fn: symbol()(string)
  is: anyVSP
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  fn: underlying()(address)
  is: '0x1b40183EFB4Dd766f11bDa7A7c3AD8982e998421'
  says: the token wraps 0x1b40183e…8421
  for:
  - what
- id: supply
  call: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyVSP is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-early
  call: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyVSP is outstanding at an earlier block
  at: 15000000
  for:
  - evidence-2
  - what
- id: supply-mid
  call: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyVSP is outstanding at an earlier block
  at: 24000000
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1c2e7118591ec1b6122e4fe3d645706a9747b10e'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:470,489,509-510); approve/transfer stay direct; no ERC-1271; supply 0; no other card."
  claims: "395c18c0d806c7cc8e4a776f9bf10eb73b4bb212382b98b9897ea9baa2a0dd37"
related: []
---

## What happens

This token wraps VSP one for one, and no anyVSP is outstanding at the block. permit and transferWithPermit accept only an ECDSA recovery equal to the holder named. A holder whose account takes real code loses only those paths; approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0x1c2e7118591ec1b6122e4fe3d645706a9747b10e#code) requires ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The supply](https://etherscan.io/address/0x1c2e7118591ec1b6122e4fe3d645706a9747b10e#readContract) is zero at the block and was zero at earlier blocks.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 458-475) and transferWithPermit (477-501) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (503-521) to pass; both call ecrecover and require a non-zero result equal to the named target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (428-434) and transfer (529-539) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verifiers call only ecrecover and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: the other 136 addresses with this code: each has its own state; this card is about anyVSP at this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
