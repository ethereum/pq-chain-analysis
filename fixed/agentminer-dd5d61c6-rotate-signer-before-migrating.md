---
id: agentminer-dd5d61c6-rotate-signer-before-migrating
format: 2
title: 'AgentMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the guardian unpauses it, a signer with real code breaks batch submissions.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  name: AgentMiner
  code: verified
  code_url: https://etherscan.io/address/0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be#code
  copies: 2
  family: 15fd4b8fcb2ef8eb3b909bf94e6df453
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setTelemetrySigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  file: src/AgentMiner.sol
  line: 132
  has: address recovered = ECDSA.recover(batchDigest(prev, rounds), signature);
  says: submitBatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  file: src/AgentMiner.sol
  line: 133
  has: if (recovered != telemetrySigner) revert BadSignature(recovered);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  file: src/AgentMiner.sol
  line: 164
  has: function setTelemetrySigner
  says: setTelemetrySigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  fn: telemetrySigner()(address)
  is: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  says: The signer it keeps in storage is 0x533380e495c0638e66f3a42d05ce6feb653f5479 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  file: 'src/AgentMiner.sol'
  line: 126
  has: 'if (paused) revert Paused();'
  says: submitBatch, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  file: 'src/AgentMiner.sol'
  lines:
  - 206
  - 208
  has: 'function unpause() external {'
  says: The owner can unpause it with unpause
  for:
  - what
  - evidence-2
  - notes
- id: guardian
  call: '0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be'
  fn: 'guardian()(address)'
  is: '0x533380e495c0638e66f3a42d05ce6feb653f5479'
  says: The guardian is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: submitBatch accepts only an ECDSA signature from telemetrySigner (lines 132-133), with no 1271 path; the codeless authority 0x5333\u20265479 (nonce 24) can rotate it via setTelemetrySigner."
  claims: "f24e28189555f4828a7050c85444bdece3dc277a529494067eb463bb95079f0f"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBatch recovers with ECDSA against telemetrySigner and reverts while paused (line 126); paused() is true; the guardian, an account without code, can unpause (lines 206-208). Every claim is backed."
  claims: "fb137ec14f625a5c7f11eddecb3cbd35ed867b5a0aa02b18bc44402416e5c395"
related: []
---

## What happens

AgentMiner checks the telemetry signer's ECDSA signature on submitted batches, but the contract is paused. The guardian can unpause it; then a signer that takes real code breaks batch submissions. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [submitBatch](https://etherscan.io/address/0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setTelemetrySigner and unpause](https://etherscan.io/address/0xdd5d61c685eb51d48d60f2b6f0c0ad46e38d41be#code) change the signer and unpause the contract, which is paused; the guardian can unpause it.
- The signer at the block is [0x5333…5479](https://etherscan.io/address/0x533380e495c0638e66f3a42d05ce6feb653f5479), an account without code.

## Reviewer notes

### Mechanism

submitBatch (src/AgentMiner.sol, line 125) recovers a signer on line 132 and tests it on line 133 against the signer it keeps in storage (telemetrySigner() returns 0x533380e495c0638e66f3a42d05ce6feb653f5479). Neither isValidSignature selector is in the code, so that account is never asked. setTelemetrySigner (src/AgentMiner.sol, line 164) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so submitBatch, the signed entry, reverts at line 126. The guardian, an account without code that has sent transactions, can unpause with unpause (line 206); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
