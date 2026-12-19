---
id: anyswapv5erc20-8b92ea35-signed-shortcut-lost
format: 2
title: anyBabyDoge permit and transferWithPermit stop for holders with real code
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
  address: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b#code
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
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - justification
  - what
- id: twp-req
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 492
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: v712
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 513
  has: return (signer != address(0) && signer == target);
  says: the typed-data check requires a non-zero recovered signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vp
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 519
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check requires the same
  for:
  - evidence-1
  - what
- id: approve
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 433
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 538
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  file: AnyswapV5ERC20.sol
  line: 375
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: symbol
  call: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  fn: symbol()(string)
  is: anyBabyDoge
  says: the token's symbol at the block
  for:
  - what
- id: usym
  call: '0xac57de9c1a09fec648e93eb98875b212db0d460b'
  fn: symbol()(string)
  is: BabyDoge
  says: the wrapped token is BabyDoge
  for:
  - what
- id: supply
  call: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  fn: totalSupply()(uint256)
  is: '2668517105163897510000000'
  says: the supply at the block
  for:
  - what
- id: supply-early
  call: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  fn: totalSupply()(uint256)
  is: '2668517105163897510000000'
  at: 25500000
  says: the same supply at block 25,500,000
  for:
  - what
- id: no-1271
  bytecode: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b'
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:473,492,513,519); approve/transfer/withdraw stay direct; no ERC-1271 selector; no other card."
  claims: "baf97c95d7fe696a9ed9ffe37de44cc7b041166d9e439c6aab5b7ec08204ce7d"
related: []
---

## What happens

This token wraps BabyDoge. Holders approve or move tokens with an ECDSA signature, or by calling approve, transfer or withdraw directly. The supply has not moved since block 25,500,000. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x8b92ea35171e29948cc9e49c52ac8db0549b7d6b#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437), transfer (533-543) and withdraw (370-380) act for msg.sender with no signature. Same code as the filed card anyswapv5erc20-a4fffc75-signed-shortcut-lost; this address is anyBabyDoge over BabyDoge, with its own supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; the code is not a proxy.
- Ruled out: who holds the supply: not read; no check shows whose money it is, so whose is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
