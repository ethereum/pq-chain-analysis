---
id: susdh-1348af57-signed-shortcut-lost
format: 2
title: sUSDh holders lose signed approvals when taking real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit under EIP-8151, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  name: sUSDh
  code: verified
  code_url: https://etherscan.io/address/0x1348af57549a0ff0cf422ebae332dd2baf26a874#code
  copies: 2
  family: c23a38e136b86e35778992c7bbb118cd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit checks deadline and nonce, matches the recovered signer to the holder and sets an allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses ecrecover and rejects failed recovery without a contract-signature fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: direct approve uses the caller and does not check a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 257
  - 290
  has: _allowances[owner][spender] = value;
  says: both paths write the allowance without a balance or supply guard
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  fn: totalSupply()(uint256)
  is: 0
  says: the share supply is zero at the pinned block
  for:
  - what
- id: direct-call
  call: '0x1348af57549a0ff0cf422ebae332dd2baf26a874'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approval succeeds at the pinned block in a read-only call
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
- who: r-1348af57, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The standalone sUSDh vault inherits permit and direct approve without overriding their allowance
    logic. No approval guard depends on supply, and the pinned direct call succeeds. INFORMATIONAL PQ-19 applies
    only after a holder migrates to real code. The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unmodified ERC20Permit checks holder recovery and shares its allowance write with direct approval; the pinned direct call succeeds despite no issued shares."
  claims: "f02f945f89fbef8e036ef57f0b886c87b9c3aa2c85b9c9cb53610aa8356339c9"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unmodified ERC20Permit checks holder recovery and shares its allowance write with direct approval; the pinned direct call succeeds despite no issued shares."
  claims: "f02f945f89fbef8e036ef57f0b886c87b9c3aa2c85b9c9cb53610aa8356339c9"
related: []
---

## What happens

sUSDh accepts signed approvals through permit; its share supply is zero at the block. Under EIP-8151, holders moving to real code lose permit but retain direct approve. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1348af57549a0ff0cf422ebae332dd2baf26a874#code) matches the recovered signer to the holder and sets an allowance.
- [approve](https://etherscan.io/address/0x1348af57549a0ff0cf422ebae332dd2baf26a874#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

sUSDh inherits ERC20Permit without overriding permit or approval logic. permit checks the caller-supplied deadline, consumes the holder's nonce, hashes the EIP-712 message, recovers the holder and calls _approve. ECDSA rejects an empty recovery result; there is no ERC-1271 fallback. Direct approve uses msg.sender and the same allowance write. Approval has no supply, balance, phase, pause or role guard. At the pinned block totalSupply is zero; this does not disable either approval entry point. The constructor deploys a standalone vault rather than proxy implementation logic.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: permit calls ECDSA.recover directly and ECDSA rejects a failed recovery.
- Ruled out: Closed path: permit has a per-signature deadline and nonce, not a global window; approval does not require shares. Direct approve succeeds in a pinned read-only call.
- Ruled out: Implementation-only address: sUSDh uses constructor configuration and the dossier identifies standalone non-proxy runtime.
- Ruled out: Stored signer rotation: the recovered signer is the holder named in each permit, not an operator key.
- Ruled out: Rated rechecked signature: approval is set in the same call that checks the permit; direct approval remains available.
- Ruled out: No replay is supplied by this dossier. This is source-level migration analysis, not an executed EIP-8151 replay. No claim is made about all assets held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
