---
id: veth-23140f76-signed-shortcut-lost
format: 2
title: Pool share permits stop for holders who migrate to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  name: VETH
  code: verified
  code_url: https://etherscan.io/address/0x804f330f9f55623a50befdf4a18812a532c82ea3#code
  proxy_of: '0x804f330f9f55623a50befdf4a18812a532c82ea3'
  copies: 4
  family: 0cb6775add23738f1bed607531e7a09b
  upgradeable: 'yes'
  admin: '0x19a02f3512bdf78114b3c50f7d22a34b1b2798ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch integrations to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x804f330f9f55623a50befdf4a18812a532c82ea3'
  file: contracts/pool/PoolERC20Permit.sol
  lines:
  - 40
  - 59
  has: require(signer == owner
  says: Permit checks deadline and nonce, recovers the holder and immediately sets an allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x804f330f9f55623a50befdf4a18812a532c82ea3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 65
  - 83
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and rejects an empty result.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x804f330f9f55623a50befdf4a18812a532c82ea3'
  file: contracts/pool/PoolERC20.sol
  lines:
  - 92
  - 95
  has: _approve(_msgSender(), spender, amount);
  says: Direct approve authorizes the caller's allowance without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x804f330f9f55623a50befdf4a18812a532c82ea3'
  file: contracts/pool/PoolERC20.sol
  lines:
  - 252
  - 262
  has: _allowances[owner][spender] = amount;
  says: Both approval paths write the allowance without pool-state guards or external calls.
  for:
  - evidence-1
  - evidence-2
- id: implementation
  storage: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000804f330f9f55623a50befdf4a18812a532c82ea3'
  says: The proxy runs the reviewed implementation.
  for:
  - notes
- id: name
  call: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  fn: name()(string)
  is: veETH-DAI Earn Pool
  says: The proxy exposes its pool token name.
  for:
  - notes
- id: domain
  call: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xc7180f0acf6ec6c2eb92f2719dd3df5f43a27c5f365f2ff96c114476f54c857f'
  says: The proxy exposes its permit domain.
  for:
  - notes
- id: supply
  call: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  fn: totalSupply()(uint256)
  is: 0
  says: The pool share supply is zero at the pinned block.
  for:
  - what
- id: direct-call
  call: '0x23140f76bcb844bc6256401dc01fb4816794db99'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only simulated direct approval succeeds at the pinned block.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-23140f76, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The pool share permit checks holder recovery beside direct approval. Pinned implementation and source
    show both reach the same allowance writer without a pool or supply guard, so absent share supply does not close
    approvals. INFORMATIONAL PQ-19; integrations should use direct approve before migration to real code. The refuter
    agrees; no correction or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned implementation and source show share permit and direct approve use the same unguarded allowance writer; absent supply does not disable approvals."
  claims: "6f4227298373f9c1b623f76ee51bb082a2a067ee3cd31fee58ce1612b8415f06"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned implementation and source show share permit and direct approve use the same unguarded allowance writer; absent supply does not disable approvals."
  claims: "6f4227298373f9c1b623f76ee51bb082a2a067ee3cd31fee58ce1612b8415f06"
related: []
---

## What happens

This pool token accepts signed approvals through permit. Under EIP-8151, holders who move to real code lose permit but retain direct approve calls; EIP-7702 delegation keeps working. Its share supply is zero at the block.

## Evidence

- [Permit](https://etherscan.io/address/0x804f330f9f55623a50befdf4a18812a532c82ea3#code) recovers the holder and sets an allowance in the same call.
- [Approve](https://etherscan.io/address/0x804f330f9f55623a50befdf4a18812a532c82ea3#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The proxy implementation slot points to VETH. Its inherited PoolERC20Permit.permit checks the deadline, hashes the current holder nonce and domain, recovers the holder using ECDSA, increments the nonce, then calls _approve. ECDSA.recover rejects an empty recovery result. _approve checks the two addresses and writes the allowance without external calls. Direct approve uses the caller instead of a recovered signature. Neither approval path has pause, supply, phase or allocation guards. The supply read is zero, but this does not disable approvals. Source evidence establishes the migration effect; no fork replay is claimed.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: Wrong implementation: the pinned EIP-1967 slot matches the dossier source address.
- Ruled out: ERC-1271 alternative: permit calls ECDSA.recover without a contract-signature branch.
- Ruled out: Permanent closure: permit and approve have no pool pause or supply guard; the direct approval read succeeds at the pinned block.
- Ruled out: Later rechecking: permit consumes the nonce and writes the allowance in the same call; this is not a voucher settlement.
- Ruled out: The row is a proxy, not the standalone implementation. Its name and domain are readable through that proxy.
- Ruled out: The dossier has no replay records. No sender-gas failure, fixed-gas failure or activity count is inferred.
- Ruled out: No assertion about unpriced holdings or depositWithPermit's underlying-token verification is made. This notice concerns this pool share token's own permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
