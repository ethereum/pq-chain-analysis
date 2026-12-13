---
id: anyswapv6erc20-11eb3aa6-signed-shortcut-lost
format: 2
title: anyMKR permit and transferWithPermit stop for holders with real code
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
  address: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x11eb3aa66fe1f2b75cb353d3e874e96968182bda#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 1888
  basis: held
activity: {}
impact: liveness
action: Tell any holder whose account takes real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  line: 470
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires a signature that recovers the target named in the call
  for:
  - evidence-1
  - justification
  - what
- id: twp-req
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  line: 489
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires a signature that recovers the target named in the call
  for:
  - evidence-1
  - justification
  - what
- id: verify712
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 509
  - 510
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 519
  - 520
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 428
  - 430
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 529
  - 535
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-open
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 347
  - 349
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes the caller's underlying with no access check
  for:
  - what
- id: deposit-mint
  source: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  file: AnyswapV6ERC20.sol
  lines:
  - 361
  - 364
  has: _mint(to, amount);
  says: a deposit mints the same amount of tokens
  for:
  - what
- id: underlying
  call: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  fn: underlying()(address)
  is: '0x9f8F72aA9304c8B593d555F12eF6589cC3A579A2'
  says: the token wraps 0x9f8f72aa…79a2
  for:
  - what
- id: supply
  call: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are outstanding at the block
  for:
  - what
- id: supply-2023
  call: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  fn: totalSupply()(uint256)
  is: '0'
  at: 23000000
  says: no tokens were outstanding at block 23,000,000 either
  for:
  - what
- id: supply-2017
  call: '0x11eb3aa66fe1f2b75cb353d3e874e96968182bda'
  fn: totalSupply()(uint256)
  is: '0'
  at: 17000000
  says: no tokens were outstanding at block 17,000,000 either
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:470,489,509,519) while approve/transfer act for msg.sender unsigned; no ERC-1271 path; fits PQ-19."
  claims: "88aca577f4b787cca38013cc62e53f37073a7d8dc417691b2f5bb94e6a0c7f30"
related: []
---

## What happens

This token wraps MKR and its supply is zero. Anyone can mint by depositing MKR. A holder approves or moves tokens by ECDSA signature, or by calling approve or transfer. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x11eb3aa66fe1f2b75cb353d3e874e96968182bda#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 458-475) and transferWithPermit (477-501) hash a typed struct with the target's nonce and require verifyEIP712 or verifyPersonalSign (503-521) to pass; both call ecrecover and require a non-zero result equal to the target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target with real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (428-430) and transfer (529-535) act for msg.sender with no signature. deposit (347-349) lets anyone mint by depositing the underlying, so the contract can restart from zero supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: not in use: supply is zero at the block, so no holder is affected today; it is a finding because anyone can deposit MKR and mint again.
- Ruled out: the parent card's anySLEEPEE token: this address is a different token (anyMKR) with a different code hash, no holder and its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
