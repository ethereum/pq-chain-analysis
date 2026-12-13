---
id: apostleclaim-90ee83d3-rotate-signer-before-migrating
format: 2
title: "Claim batches stop if the claim signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the claim signer's account takes real code; the NFT's owner or an admin can set another.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  name: ApostleClaim
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh claim signer with setSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  file: ApostleClaim.sol
  line: 323
  has: 'if (err != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();'
  says: the claim path recovers the batch's signer with ECDSA and requires it to equal the stored signer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: claim-gate
  source: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  file: ApostleClaim.sol
  line: 167
  has: 'if (!_claimActive) revert ClaimNotActive();'
  says: the claim path's only global guard is the claim-active flag
  for: [what]
- id: claim-active
  call: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  fn: isClaimActive()(bool)
  is: true
  says: claims are active at the block, so the signed path runs
  for: [what]
- id: signer-key
  call: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  fn: getSigner()(address)
  is: "0x28f5b6d4e72c733183a7ca3e72c5d88745291428"
  says: the stored claim signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x28f5b6d4e72c733183a7ca3e72c5d88745291428"
  is: empty
  says: the claim signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  file: ApostleClaim.sol
  line: 117
  has: 'function setSigner(address newSigner) external {'
  says: setSigner replaces the signer
  for: [action, evidence-2, justification]
- id: setter-gate
  source: "0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d"
  file: ApostleClaim.sol
  line: 271
  has: 'return nft.owner() == sender || nft.hasRole(ADMIN_ROLE, sender);'
  says: only the apostle NFT's owner or an admin passes the setter's gate
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the claim-active gate, the plain-key signer and the owner-or-admin setter all read as the card states."
  claims: "9a6f6df942a3e0b21c37fb9b5bbf23cc25d5f5d1356736d711a07e6fc3c19770"
related: []
---

## What happens

This claim contract accepts a batch only with a signature from its signer key, recovered with ECDSA. The path is live at the block: claims are active and the signer is a plain key. If that key's account takes real code, batches stop until the NFT's owner or an admin sets another.

## Evidence

- [the claim](https://etherscan.io/address/0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d#code) recovers the batch's signer with ECDSA and requires it to equal the stored signer (line 323).
- [the contract](https://etherscan.io/address/0x90ee83d314e44ba65932b10cb0a50aaa1ab5706d#readContract) names its claim signer, a plain key; setSigner is open to the NFT's owner or an admin.

## Reviewer notes

### Mechanism

submit (src/ApostleClaim.sol, line 162) recovers the batch signer at line 322 and requires recovered == signer (line 323). Its only global guard is the claim-active flag (line 167); the rest are per-batch (deadline, submitter match). setSigner (line 117) calls _isApprovedSender, which accepts the apostle NFT's owner() or an ADMIN_ROLE holder (line 271). getSigner() is 0x28F5...1428. Under EIP-8151 a signer whose account has real code is not recovered, so batches revert InvalidSignature.

### Checks

- Header facts at block 26,590,000; row 605 of the post-snapshot rows (#465, task #1437), family 0xb4c7ce6b.
- getSigner() is 0x28F5...1428, a plain key; isClaimActive() is true at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (isClaimActive() is true, the stored signer is a plain key) and filed from checks re-run there.
