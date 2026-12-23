---
id: anyswapv6erc20-47736ccb-signed-shortcut-lost
format: 2
title: anyDEXT permit and transferWithPermit stop for holders with real code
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
  address: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x47736ccbab8117d09540e4e56db4089a328ff7a1#code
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
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 450
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 469
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 476
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  for:
  - what
- id: verify712
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 490
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 500
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 410
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  file: AnyswapV6ERC20.sol
  line: 514
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: symbol
  call: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  fn: symbol()(string)
  is: anyDEXT
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  fn: underlying()(address)
  is: '0xfB7B4564402E5500dB5bB6d63Ae671302777C75a'
  says: the token wraps the DEXT token
  for:
  - what
- id: supply
  call: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: 1,000 anyDEXT are outstanding at the block
  for:
  - what
- id: supply-before
  call: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  at: 20000000
  says: the supply was the same at block 20,000,000
  for:
  - what
- id: nonce
  nonce: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  is: 1
  says: the token's own account has nonce 1
  for:
  - notes
- id: no-1271
  bytecode: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x47736ccbab8117d09540e4e56db4089a328ff7a1'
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
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover to equal the holder (AnyswapV6ERC20.sol:450,469,490,500) while approve and transfer stay open unsigned; no ERC-1271 path."
  claims: "ea3b8df8fe1d1abee830969a4d9387260d048f51b181d12aa34d0581a5d6a597"
related: []
---

## What happens

anyDEXT wraps DEXT one for one; 1,000 anyDEXT are outstanding, unchanged since block 20,000,000. A holder approves or moves tokens with an ECDSA signature, or by calling approve or transfer itself. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x47736ccbab8117d09540e4e56db4089a328ff7a1#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (lines 438-455) and transferWithPermit (457-481) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 483-501) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (line 408) and transfer (line 509) act for msg.sender with no signature, so the same acts stay open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads none; the vault can change minters, not the permit check.
- Ruled out: the parent card's token (anySLEEPEE) and the 136 other copies: this address has its own name (DEXTools), underlying and holders; who holds the 1,000 anyDEXT is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
