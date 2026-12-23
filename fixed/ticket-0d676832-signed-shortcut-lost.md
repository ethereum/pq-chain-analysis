---
id: ticket-0d676832-signed-shortcut-lost
format: 2
title: Ticket holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose permit, but can still approve spending directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  name: Ticket
  code: verified
  code_url: https://etherscan.io/address/0x755dc1c857cdd336c273be9780e2284b98de53ea#code
  proxy_of: '0x755dc1c857cdd336c273be9780e2284b98de53ea'
  copies: 13
  family: 41615ca7112a08399bc00b23e485564b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  has: 363d3d373d3d3d363d73755dc1c857cdd336c273be9780e2284b98de53ea5af43d82803e903d91602b57fd5bf3
  says: The row delegates to the reviewed Ticket implementation.
  for:
  - what
- id: permit
  source: '0x755dc1c857cdd336c273be9780e2284b98de53ea'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  lines:
  - 48
  - 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: Permit checks the deadline and nonce-bound owner signature before writing allowance.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x755dc1c857cdd336c273be9780e2284b98de53ea'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 53
  - 70
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects failed recovery without ERC-1271.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x755dc1c857cdd336c273be9780e2284b98de53ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 143
  has: _approve(_msgSender(), spender, amount);
  says: A caller can set its allowance directly.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x755dc1c857cdd336c273be9780e2284b98de53ea'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 278
  - 284
  has: _allowances[owner][spender] = amount;
  says: Approval writes allowance without balance, supply or controller guards.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: Direct approval succeeds at the pinned block.
  for:
  - evidence-2
  - what
- id: supply
  call: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  fn: totalSupply()(uint256)
  is: 0
  says: Token supply is zero at the block.
  for:
  - notes
- id: name
  call: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  fn: name()(string)
  is: Upshot Reward Token
  says: This clone has its own token name.
  for:
  - notes
- id: controller
  call: '0x0d676832b3d14f26d527625891ae82d7851f344d'
  fn: controller()(address)
  is: '0x4b6cf36c516c4ceafe31a4a5bef4de1c6d3502ef'
  says: This clone names its token controller.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0d676832, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ticket clone exposes ECDSA permit alongside direct approve. Both write the same allowance without
    supply or controller guards, and the direct call passes at the pinned block. Re-rated LOW to INFORMATIONAL PQ-19
    because only holders migrating to real code lose the signed shortcut; direct approval remains. Author and refuter
    agree; no correction required.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone uses unmodified ECDSA permit and direct approval; approvals bypass transfer hooks and supply guards, consistent with the pinned approval call."
  claims: "9dcab139a19d45f826440ecf1d116dd79080d7010191f20937fc1914c8bd2c98"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone uses unmodified ECDSA permit and direct approval; approvals bypass transfer hooks and supply guards, consistent with the pinned approval call."
  claims: "9dcab139a19d45f826440ecf1d116dd79080d7010191f20937fc1914c8bd2c98"
related: []
---

## What happens

Ticket accepts signed spending approvals through permit. Under EIP-8151, holders moving to real code lose this shortcut but can still call approve directly. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x755dc1c857cdd336c273be9780e2284b98de53ea#code) recovers the holder's signature and sets the spending allowance.
- [approve](https://etherscan.io/address/0x755dc1c857cdd336c273be9780e2284b98de53ea#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The clone delegates to Ticket, which inherits ControlledToken and ERC20PermitUpgradeable. permit checks the deadline, hashes owner/spender/value/current nonce/deadline in the EIP-712 domain, recovers the signer, requires equality with owner, increments the nonce and calls _approve. ECDSA rejects a failed recovery. _approve requires nonzero parties and writes the allowance without a transfer hook. approve calls the same function for msg.sender. The controller's transfer hook therefore does not guard approvals. Total supply is 0 at the block; approval does not require a token balance or positive supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: ERC-1271: the complete permit and recovery paths contain no contract-signature branch.
- Ruled out: Wrong address: the row is a 45-byte clone with its own token name and controller, not the shared implementation.
- Ruled out: Closed path: permit has per-call deadline, nonce and signature guards, not a sale window, pause or supply cap; direct approve succeeds at the block.
- Ruled out: Later rechecking: permit consumes the nonce and writes allowance in the same call; this is not a deferred settlement claim.
- Ruled out: No replay is supplied in this dossier; no activation-day gas failure or executed EIP-8151 simulation is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
