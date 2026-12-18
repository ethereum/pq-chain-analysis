---
id: anyswapv5erc20-f1b79808-signed-shortcut-lost
format: 2
title: anyGMEE permit and transferWithPermit stop for holders with real code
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
  address: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0xf1b7980826cd89a99e45eb4236492fd42d463660#code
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
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 477
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the same recovery
  line: 496
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check uses ecrecover and requires a non-zero signer equal to the target
  line: 517
  for:
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also requires the recovered signer to equal the target
  line: 523
  for:
  - justification
  - what
- id: approve-direct
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  line: 437
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  line: 542
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: name
  call: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  fn: name()(string)
  is: GAMEE
  says: the token's name at the block
  for:
  - what
- id: underlying
  call: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  fn: underlying()(address)
  is: '0xD9016A907Dc0ECfA3ca425ab20B6b785B42F2373'
  says: the token wraps 0xd9016a90...2373
  for:
  - what
- id: underlying-symbol
  call: '0xd9016a907dc0ecfa3ca425ab20b6b785b42f2373'
  fn: symbol()(string)
  is: GMEE
  says: the wrapped token is GMEE
  for:
  - what
- id: supply
  call: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  fn: totalSupply()(uint256)
  is: '24500000000000000000000'
  says: supply at the block
  for:
  - what
- id: supply-20m
  call: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  fn: totalSupply()(uint256)
  is: '24500000000000000000000'
  at: 20000000
  says: the same supply at block 20,000,000
  for:
  - what
- id: supply-24m
  call: '0xf1b7980826cd89a99e45eb4236492fd42d463660'
  fn: totalSupply()(uint256)
  is: '24500000000000000000000'
  at: 24000000
  says: the same supply at block 24,000,000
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
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:477,496,517,523); approve and transfer stay direct (437,542); no ERC-1271 selector present."
  claims: "2424d3a0ad83e8d917bf15f0547df47825e7be46652d2e137b9b334a88db1154"
related: []
---

## What happens

This token wraps GMEE and its supply has not changed since block 20,000,000. permit and transferWithPermit accept only an ecrecover that returns the named holder. A holder whose account takes real code loses those paths; approve and transfer stay open.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xf1b7980826cd89a99e45eb4236492fd42d463660#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 465-482) and transferWithPermit (484-508) require verifyEIP712 or verifyPersonalSign (510-524): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (435-441) and transfer (537-547) act for msg.sender with no signature. The token is not upgradeable; its vault (owner, the only minter) can change minters and the vault, not the permit check.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: who holds the supply: not established here, so whose is left empty; the parent card's holder is a different token's.
- Ruled out: a proxy or upgrade: none read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
