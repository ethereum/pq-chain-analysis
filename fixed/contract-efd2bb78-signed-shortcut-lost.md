---
id: contract-efd2bb78-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: a holder can still call approve, and no pool tokens exist yet.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  code: bytecode
  code_url: https://etherscan.io/address/0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e#code
  copies: 34
  family: 14fe416e35cfde32727fccb82c39a7d8
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: vault
  call: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool is registered with the Balancer V2 Vault
  for:
  - what
- id: permit-ok
  call: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  data: '0xd505accf000000000000000000000000fb1a6855ffd8b9dc7279a338d93ed8ce4eef8a69000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8875f617a43528f13655ea4195b974d0d5273deb2577995bbf878508ab1f3ed46f547c03702f3418fd9b59dc2c2104123e4f15b1b519a6d9b7acdc27921aa6aa'
  is: 0x
  says: permit accepts an ECDSA signature by the owner key over value 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  data: '0xd505accf000000000000000000000000fb1a6855ffd8b9dc7279a338d93ed8ce4eef8a69000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b8875f617a43528f13655ea4195b974d0d5273deb2577995bbf878508ab1f3ed46f547c03702f3418fd9b59dc2c2104123e4f15b1b519a6d9b7acdc27921aa6aa'
  reverts_with: BAL#504
  says: the same signature over another value is refused as an invalid signature, so the recovered signer is compared
    with the owner
  for:
  - evidence-1
  - what
- id: approve
  call: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xFB1A6855fFd8B9Dc7279A338D93ed8cE4EeF8a69'
  is: true
  says: a holder can approve a spender by calling approve directly
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: supply
  call: '0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-efd2bb78, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Gyroscope E-CLP Balancer V2 pool token (Ethereum ECLP USDC/USDT V4): permit accepts
    a holder''s ECDSA signature and refuses a changed one with BAL#504; no ERC-1271 selector in the code or its
    delegate-called library; direct approve works. A holder whose account takes real code loses permit only. Re-rated
    LOW to INFORMATIONAL PQ-19; a candidate on bytecode, supply 0 (registered pool with no liquidity). 33 other
    addresses run this code (copies, no rows per README step 5). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the pool is registered with the Vault, permit passes for the holder's key and fails for another, no ERC-1271 selector, approve is direct, supply 0 stated. Candidate on bytecode; INFORMATIONAL PQ-19 fits."
  claims: "173e35c25f4d3477b79cf74a66e4e9ff33c75a70bf12421f3ab65dd537da70e5"
related: []
---

## What happens

This Balancer pool token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. No pool tokens exist at the block.

## Evidence

- A [permit](https://etherscan.io/address/0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e) signed by a fresh key is accepted; the same signature with another amount fails as an invalid signature.
- The [contract](https://etherscan.io/address/0xefd2bb783ad6f63b638ab31d1457d1b0bb476f1e) has no ERC-1271 selector, and its total supply is zero.

## Reviewer notes

### Mechanism

Unverified code (20,964 bytes) of a Balancer V2 pool named 'Ethereum ECLP USDC/USDT V4' (getVault is the Balancer Vault). permit(address,address,uint256,uint256,uint8,bytes32,bytes32) checks an EIP-712 Permit signature against DOMAIN_SEPARATOR and nonces: a signature from a fresh test key over owner, spender 0xdead, value 1, nonce 0, deadline 4102444800 is accepted by eth_call at the block; the same v,r,s with value 2 reverts BAL#504 (invalid signature), so the signer is recovered and compared with the owner argument. The selector 0x1626ba7e is absent from the code, so a holder with real code is not asked through ERC-1271. approve(address,uint256) called by the holder itself returns true, so the direct path stays. totalSupply is 0 and the pool is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a rated issue: no fixed gas amount is known here and no transaction called this address in the 90 days; nothing breaks with nobody migrating.
- Ruled out: copies: 33 other addresses run this code; their supply and use were not read here and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
