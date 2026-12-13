---
id: weightedpool-3035917b-signed-shortcut-lost
format: 2
title: Pool token holders lose signed approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  name: WeightedPool
  code: verified
  code_url: https://etherscan.io/address/0x3035917be42af437cbdd774be26b9ec90a2bd677#code
  copies: 23
  family: 48d2998230fd3209f75f53753f901848
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool token holders to approve spenders by a direct call, not a signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the signature counts only if ecrecover returns the named account
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _approve(owner, spender, value);
  says: permit checks the owner's signature and then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 151
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recovery
  call: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  fn: inRecoveryMode()(bool)
  is: true
  says: the pool is in recovery mode at the block
  for:
  - what
- id: supply
  call: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  fn: totalSupply()(uint256)
  is: '10520363239690378'
  says: the pool token has a supply at the block
  for:
  - whose
- id: burned
  call: '0x3035917be42af437cbdd774be26b9ec90a2bd677'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: only the minimum 1,000,000 units sit at the zero address, so holders own the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-3035917b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer WeightedPool token (verified), in recovery mode and nearly empty, but holders own its
    supply. Its permit checks only an ECDSA recovery against the owner with no ERC-1271 path, beside a direct approve.
    Re-rated LOW to INFORMATIONAL, PQ-19: only a holder who moves its own account to real code loses signed approvals;
    an EIP-7702 delegation keeps recovering. Fix for holders: approve directly. project left empty (only package
    paths name Balancer). 22 other copies of the code are not covered by this row. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified permit is ECDSA-only against owner with a direct approve; supply held; all checks re-run ok"
  claims: "f3a311cbfe065e98340ad243d7eba0fa1c2e9d97a49c9842e594a19fcff6ae11"
related: []
---

## What happens

This Balancer weighted pool's token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open. The pool is in recovery mode.

## Evidence

- [permit](https://etherscan.io/address/0x3035917be42af437cbdd774be26b9ec90a2bd677#code) sets an allowance only when ecrecover returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) hashes the EIP-2612 struct with the owner's nonce and calls _ensureValidSignature, which calls _isValidSignature (EOASignaturesValidator.sol, lines 69-92): ecrecover over the EIP-712 digest, accepted only if the result is non-zero and equals the owner. There is no ERC-1271 branch. On success it calls _approve(owner, spender, value). approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature, so the same act stays open by a direct call. The Vault already has an unlimited allowance (BalancerPoolToken.allowance), and transferFrom lets a holder move its own tokens without allowance. At the block the pool is in recovery mode, its supply is 10,520,363,239,690,378 wei of pool token, of which 1,000,000 sits at the zero address, so other holders exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _isValidSignature has only ecrecover (EOASignaturesValidator.sol, lines 88-91).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity, which forwards the remaining gas.
- Ruled out: a signature checked later for another party: an allowance granted by permit stays set; nothing re-checks the signature.
- Ruled out: the path being closed: permit has no pause or recovery-mode check, so it stays callable while the pool is in recovery mode.
- Ruled out: an unused implementation: the address is a pool registered in the Vault (getPoolId returns its own address) with a supply held by holders; other copies of this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
