---
id: anyswapv6erc20-5cb4b462-signed-shortcut-lost
format: 2
title: anyROOBEE permit and transferWithPermit stop for holders with real code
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
  address: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x5cb4b462ca075558ef0343db6b55f590e47482e4#code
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
- id: name
  call: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  fn: name()(string)
  is: ROOBEE
  says: the token's name at the block
  for:
  - what
- id: underlying
  call: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  fn: underlying()(address)
  is: '0xA31B1767e09f842ECFd4bc471Fe44F830E3891AA'
  says: the token wraps the ROOBEE token
  for:
  - what
- id: supply
  call: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  fn: totalSupply()(uint256)
  is: '104888888000000000000000000'
  says: the supply at the block
  for:
  - what
- id: supply-old
  call: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  fn: totalSupply()(uint256)
  is: '104888888000000000000000000'
  at: 16000000
  says: the same supply at block 16,000,000
  for:
  - what
- id: permit-req
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  line: 474
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the named target
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  line: 493
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the named target
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  lines:
  - 513
  - 514
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - justification
  - what
- id: verify-personal
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  lines:
  - 523
  - 524
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - justification
  - what
- id: approve-direct
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  lines:
  - 432
  - 434
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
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
- id: withdraw-direct
  source: '0x5cb4b462ca075558ef0343db6b55f590e47482e4'
  file: AnyswapV6ERC20.sol
  lines:
  - 375
  - 377
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens with no signature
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (AnyswapV6ERC20.sol:474,493) need ecrecover == holder, no ERC-1271 path; approve/transfer/withdraw act for msg.sender, matching PQ-19."
  claims: "ffabb1294a6d2bee3ef99f4533d67cbefa72c740cd7f437a6685ddfa63a0a396"
related: []
---

## What happens

anyROOBEE wraps ROOBEE; its supply of 104,888,888 has not moved since block 16,000,000. permit and transferWithPermit accept only an ECDSA signature that recovers the named holder. A holder whose account takes real code loses those; approve, transfer and withdraw still work by direct call.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x5cb4b462ca075558ef0343db6b55f590e47482e4#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol line 474) and transferWithPermit (line 493) require verifyEIP712 or verifyPersonalSign (lines 507-525) to pass; both call ecrecover and require a non-zero result equal to the target named in the call. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (432-434), transfer (533-540) and withdraw (375-377) act for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: the parent card's token: its code hash differs from this address's, and its name, supply and underlying are its own; holders of this supply are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
