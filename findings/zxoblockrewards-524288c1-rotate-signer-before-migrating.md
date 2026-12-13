---
id: zxoblockrewards-524288c1-rotate-signer-before-migrating
format: 2
title: "Reward claims stop if the reward signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  name: "ZxoBlockRewards"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x443e8183c38ac58a27490e8fabe031b0342395e9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh reward signer with setSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  file: ZxoBlockRewards.sol
  line: 136
  has: 'if (err != ECDSA.RecoverError.NoError || recovered != signer) revert BadSignature();'
  says: the claim path recovers the claim's signer with ECDSA and requires it to equal the stored signer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: pause-gate
  source: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  file: ZxoBlockRewards.sol
  line: 123
  has: whenNotPaused
  says: the claim path's global guard beside the caps is the pause flag
  for: [what]
- id: not-paused
  call: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block, so the signed path runs
  for: [what]
- id: paid-today
  call: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  fn: paidToday()(uint256)
  is: 0
  says: nothing has been paid against today's cap at the block
  for: [what]
- id: daily-cap
  call: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  fn: dailyCap()(uint256)
  is: 29179085021180961
  says: today's cap is nonzero, so the cap leaves room for claims
  for: [what]
- id: signer-key
  call: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  fn: signer()(address)
  is: "0x728a52a8ddd4a583653e27e1ec51fe6c4b1b6202"
  says: the stored reward signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x728a52a8ddd4a583653e27e1ec51fe6c4b1b6202"
  is: empty
  says: the reward signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  file: ZxoBlockRewards.sol
  line: 182
  has: 'function setSigner(address signer_) external onlyOwner {'
  says: setSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b"
  fn: owner()(address)
  is: "0x443e8183c38ac58a27490e8fabe031b0342395e9"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the not-paused and cap-room reads, the plain-key signer and the owner-only setter all read as the card states."
  claims: "cb137aacebbe1d73fb837a12a5cd663069682e88a66003236d27e27a3358a597"
related: []
---

## What happens

This rewards contract pays a cumulative reward only with a claim signed by its signer key, recovered with ECDSA. The path is live: the contract is not paused, the cap has room, and the signer is a plain key. If that key's account takes real code, claims stop until the owner sets another signer.

## Evidence

- [the claim](https://etherscan.io/address/0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b#code) recovers the claim's signer with ECDSA and requires it to equal the stored signer (line 136).
- [the contract](https://etherscan.io/address/0x524288c1c88469f77dfa52fe1370e9a1e5d3b76b#readContract) names its signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

claim (src/ZxoBlockRewards.sol, line 118) builds an EIP-712 digest and recovers the signer at line 135; line 136 requires it to equal the state variable signer (line 61). Its guards are whenNotPaused (line 123), the per-claim cap and the daily cap. setSigner (line 182, onlyOwner) calls _setSigner (line 232) which writes it; owner() is 0x443e...95e9. Under EIP-8151 a signer whose account has real code is not recovered, so claims revert BadSignature.

### Checks

- Header facts at block 26,590,000; row 626 of the post-snapshot rows (#465, task #1437), family 0xba9c649f.
- signer() is 0x728a...6202, a plain key with nonce 0; the owner is a plain key.
- paused() is false, paidToday() is 0 and dailyCap() is nonzero at the block, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (not paused, today's cap has room, the stored signer is a plain key) and filed from checks re-run there.
