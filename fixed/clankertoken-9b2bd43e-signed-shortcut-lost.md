---
id: clankertoken-9b2bd43e-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct calls stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  name: "ClankerToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x53c6f1ad20f50ff61007c2caeb84b16ed80686c2"
value:
  usd: 10005
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Holders whose accounts take real code approve and delegate with direct calls instead of signatures.
evidence_level: source
checks:
- id: permit
  source: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  file: openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines: [59, 60]
  has: "address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {"
  says: permit recovers the signer with ECDSA and requires the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x4b800e460000000000000000000000008bc4ad3fee01bb48b69160e3c40dae75622fceea000000000000000000000000000000000000000000000000000000000000dead"
  says: a permit whose signature recovers anyone but the holder is refused (ERC2612InvalidSigner)
  for: [what, evidence-1, justification]
- id: bysig
  source: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  file: openzeppelin/contracts/governance/utils/Votes.sol
  line: 154
  has: "address signer = ECDSA.recover("
  says: delegateBySig recovers the signer with ECDSA
  for: [what, evidence-2]
- id: bysig-delegate
  source: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  file: openzeppelin/contracts/governance/utils/Votes.sol
  line: 161
  has: "_delegate(signer, delegatee);"
  says: and delegates that signer's votes
  for: [what, evidence-2]
- id: delegate
  source: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  file: openzeppelin/contracts/governance/utils/Votes.sol
  line: 135
  has: "function delegate(address delegatee) public virtual {"
  says: delegate is the direct path for votes
  for: [evidence-3, action]
- id: approve
  call: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-3, justification, action]
- id: no-1271
  bytecode: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1, evidence-2]
- id: supply
  call: "0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7"
  fn: totalSupply()(uint256)
  is: "100000000000000000000000000000"
  says: the token has a supply
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit:59-60) and delegateBySig (Votes:154,161) recover with ECDSA; approve and delegate stay as direct calls; no 1626ba7e in the code."
  claims: "b8f7f9ef4b246db2b54f35407741ed89cd7464be98afe0655d02da9f84220c82"
related: []
---

## What happens

This Clanker token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct
approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an
EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7#code) recovers the signer with ECDSA and requires the holder; the code
  never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7#code) recovers the signer with ECDSA and delegates that signer's
  votes.
- [approve and delegate](https://etherscan.io/address/0x9b2bd43e03d2d2648684519e83bc11b9ad8a3bd7#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

ClankerToken inherits OpenZeppelin 5's ERC20Permit and ERC20Votes. permit (ERC20Permit.sol, lines 42-64) recovers the
EIP-712 digest with ECDSA.recover (line 59) and requires the holder (line 60); delegateBySig (Votes.sol, lines
143-162) recovers its signer (line 154) and delegates that signer's votes (line 161). approve (ERC20.sol, line 120)
and delegate (Votes.sol, line 135) act for the caller. Under EIP-8151 a holder with real code is not recovered, so
only its signed paths stop; the token is not upgradeable.

### Checks

- Header facts at block 26,590,000; row 834 of the post-snapshot rows (#465, task #604), family `0x2a20c085`.
- A permit with a foreign signature reverts ERC2612InvalidSigner; approve from any address returns true.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).
