---
id: marketmodule-ee3ac7cf-rotate-signer-before-migrating
format: 2
title: "Verifier signatures stop if the verifier key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; the governor's owner can set another.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  name: "MarketModule"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee3ac7cf865a3d917132d9f09653b45950764ff8#code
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
action: "Set a fresh verifier with setVerifier, while no market is set, before the current key takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  file: MarketModule.sol
  line: 574
  has: 'if (_recover(verificationDigest(msg.sender, validUntil), signature) != verifier()) revert InvalidSignature();'
  says: the verification path recovers the signer with ECDSA and requires it to equal verifier()
  for: [what, evidence-1, justification]
- id: recover-impl
  source: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  file: MarketModule.sol
  line: 1175
  has: 'signer = ecrecover(digest, v, r, s);'
  says: _recover answers with ecrecover
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: signer-key
  call: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  fn: verifier()(address)
  is: "0xf20c0bbf75c71e68d36bb56dca0f57dfdf59371f"
  says: the stored verifier at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0xf20c0bbf75c71e68d36bb56dca0f57dfdf59371f"
  is: empty
  says: the verifier's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  file: MarketModule.sol
  lines: [438, 439]
  has: 'if (market() != address(0) || msg.sender != governor.owner()) revert Unauthorized();'
  says: setVerifier accepts only the governor's owner, and only while no market is set
  for: [action, evidence-2, justification]
- id: market-zero
  call: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  fn: market()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no market is set at the block, so the setter still runs
  for: [action, what]
- id: governor
  call: "0xee3ac7cf865a3d917132d9f09653b45950764ff8"
  fn: governor()(address)
  is: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  says: the governor contract the setter's gate reads
  for: [action]
- id: governor-contract
  code: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  is: contract
  says: the governor is a contract
  for: [action]
- id: governor-owner
  call: "0xc190e03da52b9dd817420b7d6a3a69dc7a7456c3"
  fn: owner()(address)
  is: "0x44568a59113af4d60ca32588eebd7bee4a4bdda6"
  says: the governor's owner, the only address that can set a fresh verifier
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the ecrecover in _recover, the plain-key verifier, market() zero and the governor chain of the setter gate all read as the card states."
  claims: "b8b3737e6d4ce2dd2826fa32b203072fee6dce1b66de6d7f3629b73647d236eb"
related: []
---

## What happens

This market module accepts a user's verification only with a signature from its verifier key, recovered with ECDSA. The path is live: the verifier is a plain key and its guards are per-message. If that key's account takes real code, verifications stop until the governor's owner sets another.

## Evidence

- [the verification](https://etherscan.io/address/0xee3ac7cf865a3d917132d9f09653b45950764ff8#code) recovers the signer with ECDSA and requires it to equal verifier() (line 574).
- [the contract](https://etherscan.io/address/0xee3ac7cf865a3d917132d9f09653b45950764ff8#readContract) names its verifier, a plain key; setVerifier is the governor owner's while no market is set.

## Reviewer notes

### Mechanism

The verification path (src/modules/MarketModule.sol, line 574) requires _recover(...) == verifier(); _recover ecrecovers at line 1175. Its guards are per-message (validUntil, a per-user verification nonce); there is no global gate. setVerifier (line 438) accepts only governor.owner() and only while market() is zero; market() is zero at the block. verifier() is 0xf20C...371f; governor() is 0xc190...56C3, a contract whose owner() is 0x4456...DDa6. Under EIP-8151 a signer whose account has real code is not recovered, so verifications revert InvalidSignature.

### Checks

- Header facts at block 26,590,000; row 682 of the post-snapshot rows (#465, task #1437), family 0xddb804e0.
- verifier() is 0xf20C...371f, a plain key; market() is zero.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the stored verifier is a plain key, market() is zero so the setter still runs, the governor's owner is 0x4456...DDa6) and filed from checks re-run there.
