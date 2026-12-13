---
id: stablepool-b73df2dd-signed-shortcut-lost
format: 2
title: Holders of this unused pool token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  name: StablePool
  label: 'created by Balancer V3: Stable Pool Factory'
  code: verified
  code_url: https://etherscan.io/address/0xb73df2dd00e14152479a85f6c81f2d979a4ecf39#code
  copies: 117
  family: 366989af0e34eb28f52141e2470ec064
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 7f4b800e46
  says: the code reverts with ERC2612InvalidSigner when the recovered address is not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vault-approve
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 7fe1f21c67
  says: permit and approve call the vault's approve(owner, spender, amount)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: vault
  call: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  fn: getVault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: the pool's vault is the Balancer V3 vault
  for:
  - evidence-2
  - what
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  is: true
  says: the vault has this pool registered
  for:
  - evidence-3
  - what
- id: uninit
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInitialized(address)(bool)
  args:
  - '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  is: false
  says: the pool was never initialized
  for:
  - evidence-3
  - what
- id: supply
  call: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool token exists
  for:
  - what
- id: paused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getPoolPausedState(address)(bool,uint32,uint32,address)
  args:
  - '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  is:
  - true
  - 1868210243
  - 1883762243
  - '0x0000000000000000000000000000000000000000'
  says: the pool is paused, with no pause manager
  for:
  - evidence-3
  - what
- id: name-src
  source: '0xb73df2dd00e14152479a85f6c81f2d979a4ecf39'
  file: '@balancer-labs/v3-pool-stable/contracts/StablePool.sol'
  line: 44
  has: contract StablePool is
  says: the verified source declares the contract StablePool
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b73df2dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xb73df2dd is a Balancer V3 pool token (unverified, judged from bytecode and eth_call): permit
    accepts only the holder''s ECDSA signature, with no ERC-1271 path, and the pause does not block it; approve
    returns true directly. Registered but never initialized, supply 0, paused: dormant. PQ-19, INFORMATIONAL (re-rated
    from LOW), candidate. Refuter agrees; no corrections. Reopened before filing to state the contract name the
    newly verified source declares.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ecrecover with no ERC-1271 (BalancerPoolToken permit) beside direct approve; all checks ok at block 26438999: registered, uninit, paused, supply 0"
  claims: "e7cdecbcc4d4d569ec94564acb8adbadebee8bd64a9aa016240e21942d93f814"
related: []
---

## What happens

This Balancer pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The pool was never initialized, has no supply and is paused.

## Evidence

- [permit](https://etherscan.io/address/0xb73df2dd00e14152479a85f6c81f2d979a4ecf39#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb73df2dd00e14152479a85f6c81f2d979a4ecf39#code) sets the caller's own allowance in the Balancer vault without a signature.
- The [vault](https://etherscan.io/address/0xba1333333333a1ba1108e8412f11850a5c319ba9#readContract) reports this pool registered, not initialized and paused.

## Reviewer notes

### Mechanism

Read from the runtime code's disassembly. permit (selector 0xd505accf) checks the deadline, increments the holder's nonce, hashes the EIP-2612 permit typehash with the domain separator, and calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL, all gas forwarded). If the recovered address is not the holder named in the call it reverts with ERC2612InvalidSigner (0x4b800e46); otherwise it calls the vault's approve(owner, spender, amount) (0xe1f21c67) on the immutable vault 0xba13...9ba9. approve (0x095ea7b3) calls the same vault approve for msg.sender, with no signature. Neither ERC-1271 selector is in the code. Under EIP-8151 a holder whose account has real code recovers to nothing and loses permit only; a 7702 delegation still recovers. At the block the vault reports the pool registered but not initialized and paused (pause window end 1868210243, buffer end 1883762243, no pause manager), and totalSupply is 0: no pool token exists today. Governance can unpause it, and after the buffer period anyone could initialize it, so the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 117 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS; the family's replay under EIP-8151 alone succeeds.
- Ruled out: not in use as implementation code: this is a pool registered in the Balancer V3 vault at its own address, not behind a proxy; it is dormant (uninitialized, paused, zero supply), not closed for good, since governance can unpause it and the pause expires after the buffer period.
- Ruled out: other copies of this code (116 more addresses) are not judged here; their state differs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
