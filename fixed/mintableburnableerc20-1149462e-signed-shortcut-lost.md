---
id: mintableburnableerc20-1149462e-signed-shortcut-lost
format: 2
title: Token holders lose signed approvals when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses permit, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1149462e1e95d84687f404250a5f333dc315f844'
  name: MintableBurnableERC20
  code: verified
  code_url: https://etherscan.io/address/0x1149462e1e95d84687f404250a5f333dc315f844#code
  copies: 3
  family: bb8d25cdfddaa8bc1fbc5b85c0630de5
  upgradeable: 'no'
  admin: '0xfb3485c2e209a5cfbdc1447674256578f1a80ee3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch permit-based flows to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1149462e1e95d84687f404250a5f333dc315f844'
  file: dependencies/solmate-6.2.0/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit checks deadline and owner nonce, recovers the holder with ecrecover and sets allowance on a matching
    recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1149462e1e95d84687f404250a5f333dc315f844'
  file: dependencies/solmate-6.2.0/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve directly sets the caller's allowance without signature or supply guards
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherit
  source: '0x1149462e1e95d84687f404250a5f333dc315f844'
  file: src/tokens/MintableBurnableERC20.sol
  lines:
  - 11
  - 25
  has: contract MintableBurnableERC20 is ERC20, OwnableOperators, IMintableBurnable
  says: the deployed token inherits ERC20 without overriding permit or approve
  for:
  - justification
  - what
- id: supply
  call: '0x1149462e1e95d84687f404250a5f333dc315f844'
  fn: totalSupply()(uint256)
  is: 0
  says: there are no issued tokens at the pinned block
  for:
  - what
- id: direct-call
  call: '0x1149462e1e95d84687f404250a5f333dc315f844'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a read-only simulation of direct approval succeeds despite the zero supply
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
- who: r-1149462e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This standalone token inherits holder-signed permits beside direct approve. The approval paths
    have no supply guard; the pinned direct approval succeeds. INFORMATIONAL PQ-19 applies only when a holder migrates
    to real code. The reader accepted the author and refuter checks unchanged.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit checks holder recovery while approve writes the same allowance directly; source has no approval supply guard, and the pinned direct call succeeds."
  claims: "a2cae2bbe868f9832e015cf3867ab62c4e45a0c2e9a006ec27a183d67f5255b3"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit checks holder recovery while approve writes the same allowance directly; source has no approval supply guard, and the pinned direct call succeeds."
  claims: "a2cae2bbe868f9832e015cf3867ab62c4e45a0c2e9a006ec27a183d67f5255b3"
related: []
---

## What happens

This token uses ECDSA permits to set allowances; holders moving to real code lose permit but retain direct approve calls. EIP-7702 delegation keeps working. The token has no issued supply at the block.

## Evidence

- [Permit](https://etherscan.io/address/0x1149462e1e95d84687f404250a5f333dc315f844#code) requires the recovered address to match the holder before setting an allowance.
- [Approve](https://etherscan.io/address/0x1149462e1e95d84687f404250a5f333dc315f844#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The deployed token inherits ERC20 permit and approve without overriding either. permit checks its supplied deadline, hashes the domain, owner, spender, value and per-owner nonce, recovers with ecrecover, requires the nonzero recovered address to equal owner, then updates allowance. Under EIP-8151 real code at that holder prevents recovery; delegation indicators remain exempt. approve writes allowance[msg.sender][spender] directly. Neither path checks balance, supply, operator status or a pause flag. totalSupply is 0 at the pinned block, but that does not disable approvals. Minting and burning are restricted to owner or operators and do not gate permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the entire permit body contains no contract-signature branch.
- Ruled out: Closed path: no persistent enable flag, supply cap or balance guard applies to permit or approve; the caller supplies the deadline.
- Ruled out: Unused implementation: source has a constructor, no initializer or delegation path; dossier identifies this address as a nonproxy deployment.
- Ruled out: Fixed signer: permit checks its owner argument, not the token administrator.
- Ruled out: Fixed-gas recovery: the source uses Solidity ecrecover without an explicit gas budget. The dossier has no replay evidence for a separate sender-gas issue.
- Ruled out: No claim is made that the deployment holds no assets; totalSupply describes issued tokens, not asset holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
