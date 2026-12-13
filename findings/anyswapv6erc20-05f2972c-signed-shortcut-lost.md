---
id: anyswapv6erc20-05f2972c-signed-shortcut-lost
format: 2
title: anyRADIO permit and transferWithPermit stop for holders with real code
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
  address: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x05f2972cd67705e7f2dcbffd0daa3f939b61020b#code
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
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 466
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 485
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 506
  has: return (signer != address(0) && signer == target);
  says: the typed-data check requires a non-zero ecrecover result equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 516
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also requires a non-zero ecrecover result equal to the target
  for:
  - justification
  - what
- id: approve-direct
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 426
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 530
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  file: AnyswapV6ERC20.sol
  line: 368
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: name
  call: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  fn: symbol()(string)
  is: anyRADIO
  says: the token is anyRADIO
  for:
  - what
- id: underlying-symbol
  call: '0x7a5d3a9dcd33cb8d527f7b5f96eb4fef43d55636'
  fn: symbol()(string)
  is: RADIO
  says: the wrapped token is RADIO
  for:
  - what
- id: supply
  call: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  fn: totalSupply()(uint256)
  is: '77000000000000000000000000'
  says: 77 million anyRADIO are outstanding at the block
  for:
  - what
- id: supply-before
  call: '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  fn: totalSupply()(uint256)
  is: '77000000000000000000000000'
  at: 20000000
  says: the supply was the same at block 20,000,000
  for:
  - what
- id: backing
  call: '0x7a5d3a9dcd33cb8d527f7b5f96eb4fef43d55636'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05f2972cd67705e7f2dcbffd0daa3f939b61020b'
  is: '52178892347623384755573895'
  says: the token holds RADIO that backs part of the supply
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (AnyswapV6ERC20.sol:454,473) need ecrecover==target with no ERC-1271 path; approve/transfer stay direct, matching PQ-19."
  claims: "329762d4e3fd7c066fb6ce60f210de788423e9c8a965bc6f942acb1764107544"
related: []
---

## What happens

anyRADIO wraps RADIO one for one; its 77 million supply has not changed since block 20,000,000. permit and transferWithPermit accept only an ecrecover equal to the named holder. A holder whose account takes real code loses them; approve, transfer and withdraw still work directly.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x05f2972cd67705e7f2dcbffd0daa3f939b61020b#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol line 454) and transferWithPermit (line 473) require verifyEIP712 or verifyPersonalSign (lines 499-517) to pass; both call ecrecover and require a non-zero result equal to the target named in the call. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (line 424), transfer (line 530) and withdraw (line 367) act for msg.sender with no signature, so the same acts stay open by a direct call. Same code hash as the parent card's token (anySLEEPEE), but this deployment is anyRADIO with its own supply and holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both verify functions call only ecrecover (lines 499-517).
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the code has no DELEGATECALL and the address is not upgradeable; the vault can mint and withdraw for others but cannot change the permit check.
- Ruled out: holders: no check here names the holders, so whose money it is stays unstated; the 136 other copies are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
