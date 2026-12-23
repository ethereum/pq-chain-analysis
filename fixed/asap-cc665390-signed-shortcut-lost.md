---
id: asap-cc665390-signed-shortcut-lost
format: 2
title: ASAP holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc665390b03c5d324d8faf81c15ecee29a73bcb4'
  name: ASAP
  project: chainswap
  code: verified
  code_url: https://etherscan.io/address/0x2d7c1854f68ff40db69026ebab2b956a9a204f66#code
  proxy_of: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  copies: 1
  upgradeable: 'yes'
  admin: '0xef4d1dd816b73e52905d58edbc5f106dc674fa67'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell ASAP holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: name
  source: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  file: ASAP.sol
  line: 8
  has: contract ASAP is PermitERC20UpgradeSafe
  says: the implementation's verified contract is named ASAP
  for:
  - name
  - what
- id: team
  source: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  file: ASAP.sol
  line: 11
  has: ChainSwap.com Governance Token
  says: the verified source names the token ChainSwap.com Governance Token
  for:
  - project
  - what
- id: ecrecover
  source: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  file: Include.sol
  lines:
  - 1602
  - 1604
  has: require(recoveredAddress != address(0) && recoveredAddress == owner
  says: permit recovers the signer with ecrecover, requires it to be the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  file: Include.sol
  lines:
  - 1593
  - 1600
  has: require(deadline >= block.timestamp, 'permit EXPIRED');
  says: permit's only guards before the signature are the deadline and the owner's nonce
  for:
  - what
- id: approve
  source: '0x2d7c1854f68ff40db69026ebab2b956a9a204f66'
  file: Include.sol
  lines:
  - 1361
  - 1362
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0xcc665390b03c5d324d8faf81c15ecee29a73bcb4'
  file: __AdminUpgradeabilityProductProxy__.sol
  lines:
  - 404
  - 405
  has: function __upgradeTo__(address newImplementation) external ifAdmin
  says: the proxy's admin can replace the implementation
  for:
  - evidence-2
  - what
- id: only-admin
  source: '0xcc665390b03c5d324d8faf81c15ecee29a73bcb4'
  file: __AdminUpgradeabilityProductProxy__.sol
  line: 356
  has: require (msg.sender == _admin(), 'only admin');
  says: ifAdmin lets only the stored admin call the upgrade functions
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xcc665390b03c5d324d8faf81c15ecee29a73bcb4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ef4d1dd816b73e52905d58edbc5f106dc674fa67'
  says: the proxy admin at the block is 0xef4d1dd816b73e52905d58edbc5f106dc674fa67, not zero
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
- who: r-cc665390, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChainSwap ASAP proxy: permit ECDSA-only and live; approve works; the proxy admin can upgrade.
    PQ-19 INFORMATIONAL candidate (whose open). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ChainSwap ASAP proxy: permit ECDSA-only and live; approve works; admin can upgrade. Checks back each part; whose open. PQ-19 INFORMATIONAL."
  claims: "ac420474a212ea4860461d9e23dfb7c512b9c7d7ba3c88d65d151f2bc603d73b"
related: []
---

## What happens

ChainSwap's ASAP token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. The permit path is live: only a deadline and nonce guard it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The proxy admin can upgrade the code.

## Evidence

- [permit](https://etherscan.io/address/0x2d7c1854f68ff40db69026ebab2b956a9a204f66#code) approves only when the ECDSA-recovered address equals the owner; approve needs no signature.
- The [proxy](https://etherscan.io/address/0xcc665390b03c5d324d8faf81c15ecee29a73bcb4#code) lets its admin replace the implementation.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is ASAP (PermitERC20UpgradeSafe). permit (Include.sol, lines 1593-1605) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover and requires it to equal owner, then calls _approve. There is no ERC-1271 branch and no pause, so the path is live for every holder with an ECDSA key. approve (lines 1361-1364) sets the caller's allowance with no signature, so a holder with real code keeps the same act by a direct call. The proxy's __upgradeTo__ and __upgradeToAndCall__ (lines 404, 422) are guarded by ifAdmin (line 356); the EIP-1967 admin slot holds 0xef4d1dd816b73e52905d58edbc5f106dc674fa67, an account without code and with nonce 0 at the block, presumed live. Supply is 100,000,000 ASAP, minted at block 12,888,320: 50,000,000, 10,000,000 and 10,000,000 to three contracts that still hold them at the block, and 30,000,000 to 0x0316…2241, which sent it all to 0x2117…2a8f at block 12,888,388.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: permit has none (lines 1602-1603), so this is not the not-affected library case.
- Ruled out: Breaking by itself: ecrecover is called by Solidity with all gas, no fixed gas amount; nothing breaks unless a holder moves to real code.
- Ruled out: A closed path: permit has no pause or flag; only the deadline in the signed message and the per-owner nonce.
- Ruled out: Holders that are contracts: 70,000,000 ASAP sit in three contracts with code, which cannot sign a permit today either.

### Questions

- Whose tokens are at stake: 70,000,000 ASAP sit in three contracts (0xece0…6909, 0x4c29…83a2, 0xc6d2…2db4) that look like ChainSwap's own, and 30,000,000 went through 0x0316…2241 to 0x2117…2a8f (78,422 ASAP left at the block); who holds the rest, users or the team, was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
