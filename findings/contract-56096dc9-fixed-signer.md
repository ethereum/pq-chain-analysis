---
id: contract-56096dc9-fixed-signer
format: 2
title: Policy verifier rejects all attestations once its one attester takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users of the verifier lose the policy check and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  name: "LatticeSdnPolicyVerifier"
  code: verified
  code_url: https://etherscan.io/address/0x56096dc9d92b32dd8fa530240537d3d61dd363bb#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new verifier with another attester before the attester's account moves to real code; this one cannot
  replace it.
evidence_level: bytecode
checks:
- id: verify
  selector: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: verifyPolicy(bytes,bytes)
  says: the policy check verifyPolicy is in the code
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  has: 5f525f60205260ff60405f205416156113dc57
  says: each recovered address is looked up in the attester mapping at slot 0, and an unregistered one ends the
    check
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: threshold()(uint256)
  is: '1'
  says: one attester signature is enough
  for:
  - evidence-1
  - justification
  - what
- id: count
  storage: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the attester list holds one address
  for:
  - action
  - justification
  - what
- id: attester
  storage: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  slot: '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6'
  is: '0x00000000000000000000000053cf9ed562f450afbf2ce4e0460049c035e22790'
  says: the one attester is 0x53cf9ed5
  for:
  - action
  - justification
  - what
- id: attesters
  call: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: attesters()(address[])
  is:
  - '0x53cf9ed562f450afbf2ce4e0460049c035e22790'
  says: the attester list is 0x53cf9ed5 alone
  for:
  - what
- id: registered
  call: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: isRegisteredAttester(address)(bool)
  args:
  - '0x53cf9ed562f450afbf2ce4e0460049c035e22790'
  is: 'true'
  says: 0x53cf9ed5 is registered
  for:
  - what
- id: noadd
  selector: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: addAttester(address)
  absent: true
  says: no addAttester function
  for:
  - action
  - justification
  - what
- id: noset
  selector: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  fn: setThreshold(uint256)
  absent: true
  says: no setThreshold function
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: signercode
  code: '0x53cf9ed562f450afbf2ce4e0460049c035e22790'
  is: empty
  says: the attester's account has no code today
  for:
  - action
  - what
- id: signernonce
  nonce: '0x53cf9ed562f450afbf2ce4e0460049c035e22790'
  is: 0
  says: the attester has never sent a transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56096dc9d92b32dd8fa530240537d3d61dd363bb'
  is: '0'
  says: the verifier holds no ETH
  for:
  - what
- id: "who-sends"
  selector: "0x56096dc9d92b32dd8fa530240537d3d61dd363bb"
  fn: "verifyPolicy(bytes,bytes)"
  says: "any contract or account asks for the check and brings the attester's signature"
  for:
  - what
  - justification
  - notes
- id: pool-reader
  call: "0xd2c4511f241ba48dd84a95d73050674821e7fa70"
  fn: policyVerifier()(address)
  is: "0x56096dc9d92b32dd8fa530240537d3d61dd363bb"
  says: "the one contract that holds this verifier's address, as an immutable"
  for: [notes]
- id: pool-deposits-only
  call: "0xd2c4511f241ba48dd84a95d73050674821e7fa70"
  fn: policyAppliesToOperations()(uint256)
  is: 1
  says: "the pool asks for the policy on deposits only, not on transfers or withdrawals"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-56096dc9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should say: keep the attester key an
    EOA or 7702 delegation, and deploy a new verifier with a new attester before that key moves to real code (the
    card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified policy verifier, not a SimpleMultiSig wallet: verifyPolicy recovers attester signatures
    (ecrecover with all gas) and looks each up in an attester mapping; one attester, 0x53cf9ed5, set at deployment,
    threshold one, no setter (no SSTORE in the runtime code or its delegatecalled library). Moved from wallets-fixed-signers
    to fixed-signer (PQ-17), INFORMATIONAL notice (was HIGH by the old registry). Correction from the refuter: the
    empty action now says to deploy a new verifier with another attester first. Open question kept on who holds
    the key and who calls verifyPolicy, so whose stays empty and it stays a candidate.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks confirm one stored attester, threshold 1, no addAttester/setThreshold and no ERC-1271 path: PQ-17 migration-notice holds"
  claims: "7f0b828606d6d52f23f20f6a32ccd847a9dff8307d334ffc9bd8c57d718d8a50"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the single registered attester, the missing add/set functions and the all-gas ECDSA lookup are checked; the attester account is code-less at the block"
  claims: "0e0739430699a9e3c20d3ac1b5e71b35c28c20c5d3431bec6431da7e68e52fb7"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: its one reader, ShieldedPool, asks the verifier on deposits only (policyAppliesToOperations = 1), so users keep their exit; nothing held here; attester list fixed, so third-party."
  claims: "62350cc02ea986810e2536ede8ba495bf23c50ecc5dbb24d135fc49dc92aa1b9"
related: []
---

## What happens

This verifier accepts a policy only with an ECDSA signature from a registered attester, and one is enough. Its one attester was set at deployment and no function replaces it. If that account takes real code, every check fails. Users of the verifier cannot make it vouch. It holds no ETH at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0x56096dc9d92b32dd8fa530240537d3d61dd363bb#code) recovers each signature with ECDSA and looks the address up in its attester list, with a threshold of one.

## Reviewer notes

### Mechanism

The code (6,462 bytes) was read from bytecode. verifyPolicy(bytes,bytes) decodes the evidence, checks the domain, rule version and a 7,200-second attestation age (constants in the code), then loops over the signatures: each is recovered with the ecrecover precompile, forwarding all gas (PUSH1 1, GAS, STATICCALL at 0x152b, after an s upper-bound check), must be non-zero and above the previous one, and must have its flag set in the mapping at slot 0 (bytes at 0x13b4); an unregistered signer returns false. The count must reach threshold() = 1, a constant. The list attesters() (array at slot 1, length 1) holds 0x53cf9ed562f450afbf2ce4e0460049c035e22790. The runtime code has no SSTORE opcode; its other calls are STATICCALLs to itself and DELEGATECALLs to the hash library 0x1f74ed00e1192946a03a731914fb515e9229b0ad (a constant), whose code has no SSTORE either. So the attester list and threshold were written at deployment and nothing replaces them: a new deployment is the only change. Amended text: users of the verifier need the key's signature and lose the policy check when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for an attester with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the code has no plain CALL opcode.
- Ruled out: a setter for the attesters or threshold: no SSTORE in the runtime code or in the delegate-called library; addAttester, setAttesters and setThreshold selectors are absent.
- Ruled out: fixed-gas recovery: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: the old note's SimpleMultiSig placement: this code is a policy verifier, not a wallet, so the issue is fixed-signer, not wallets-fixed-signers.
- Readers, from two searches. Execution traces, blocks 24,000,000 to 26,438,999: nothing reached this address. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: one holder, ShieldedPool 0xd2c4511f, which has it as an immutable policy verifier for deposits only. Withdrawals never ask it (ShieldedPool.sol 384-388), so users keep their exit and the pool doesn't count as a reader that locks funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
