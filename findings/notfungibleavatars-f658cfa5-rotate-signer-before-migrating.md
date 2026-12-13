---
id: notfungibleavatars-f658cfa5-rotate-signer-before-migrating
format: 2
title: "Ticket moves stop if the ticket signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the ticket signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  name: "NotFungibleAvatars"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf658cfa510d8daa57179347770f3b7901af1199d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb9151912e5235bfcd6a84bad91602b1d689e7f22"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh ticket signer with setSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  file: NotFungibleAvatars.sol
  line: 204
  has: 'if (ECDSA.tryRecoverCalldata(digest, signature) != signer) revert BadSignature();'
  says: the move path recovers the signature with ECDSA and requires it to equal the stored signer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: move-guards
  source: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  file: NotFungibleAvatars.sol
  line: 202
  has: 'if (block.timestamp > deadline) revert Expired();'
  says: the move path's guards are per-move (a deadline and the ticket rules), with no global gate
  for: [what]
- id: signer-key
  call: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  fn: signer()(address)
  is: "0x60478a2cb49f93245a6af50cfad399fbfc7e6597"
  says: the stored ticket signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x60478a2cb49f93245a6af50cfad399fbfc7e6597"
  is: empty
  says: the ticket signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  file: NotFungibleAvatars.sol
  line: 389
  has: 'function setSigner(address s) external onlyOwner {'
  says: setSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0xf658cfa510d8daa57179347770f3b7901af1199d"
  fn: owner()(address)
  is: "0xb9151912e5235bfcd6a84bad91602b1d689e7f22"
  says: the owner who can set a fresh signer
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the per-move deadline guard, the plain-key signer and the owner-only setter all read as the card states."
  claims: "720e776668a77a0f0c083d74f302b5b011c06a6133d71cf756e689ee0b3c1b6e"
related: []
---

## What happens

This avatar contract moves waiting tickets between wallets only with a signature from its signer key, recovered with ECDSA. The path is live: the signer is a plain key and the guards are per-move. If that key's account takes real code, ticket moves stop until the owner sets another signer.

## Evidence

- [the move](https://etherscan.io/address/0xf658cfa510d8daa57179347770f3b7901af1199d#code) recovers the signer with ECDSA and requires it to equal the stored signer (line 204).
- [the contract](https://etherscan.io/address/0xf658cfa510d8daa57179347770f3b7901af1199d#readContract) names its signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

moveTickets (NotFungibleAvatars.sol, line 199) recovers at line 203 and requires the result to equal signer (line 204); a second signed route checks the same signer at line 243. Its guards are per-move (a deadline at line 202, the ticket rules); there is no global gate. setSigner (line 389) is onlyOwner. signer() is 0x6047...6597. Under EIP-8151 a signer whose account has real code is not recovered, so ticket moves revert BadSignature.

### Checks

- Header facts at block 26,590,000; row 665 of the post-snapshot rows (#465, task #1437), family 0xd3d46922.
- signer() is 0x6047...6597, a plain key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the stored signer is a plain key, the path's guards are per-move only) and filed from checks re-run there.
