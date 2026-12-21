---
id: vaultv2-9b79edf1-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  name: "VaultV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b79edf13a719e618f08ae1d7a93118151235f25#code
  proxy_of:
  copies: 17
  family: "0xb87264448eb495fa597c09eb4a576b7d6f029cb98957d3cb2491904a39abd8e9"
  upgradeable:
  admin: "0x6e80164ea60673d64d5d6228beb684a1274bb017"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit
  selector: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the vault's shares have a permit
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x815e1d64"
  says: a permit whose signature recovers anyone but the holder is refused (InvalidSigner)
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve
  call: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [what, evidence-2, justification, action]
- id: supply
  call: "0x9b79edf13a719e618f08ae1d7a93118151235f25"
  fn: totalSupply()(uint256)
  is: "3999732329350848411"
  says: "the vault has shares outstanding: it is in use"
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: permit recovers with ecrecover and requires the holder; approve sets the allowance without a signature."
  claims: "a157239eac096e214cf1a920f9197c1bac54261c44b22667b147d79627eecf33"
related: []
---

## What happens

This Morpho vault's shares can be approved with an ECDSA-signed permit or a direct approve call. A holder whose
account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9b79edf13a719e618f08ae1d7a93118151235f25#code) recovers the signer with ecrecover and requires it to be the holder;
  the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9b79edf13a719e618f08ae1d7a93118151235f25#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/VaultV2.sol, lines 886-899) builds the EIP-712 digest, recovers it with ecrecover (line 894) and requires
the holder (line 895) before setting the allowance. approve (line 879) sets the caller's allowance directly. The
checks call the deployed code, because the verified files hold a second VaultV2.sol under lib/. Neither
isValidSignature selector is in the code. Under EIP-8151 a holder with real code is not recovered, so only its
permits stop.

### Checks

- Header facts at block 26,590,000; 17 vaults created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465), each its own vault; this one holds the most ($2) and has 3.9997e18 shares outstanding.
- Ruled out: another signed function: permit is the only one in the source that recovers a signature.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 19 of the post-snapshot rows).
