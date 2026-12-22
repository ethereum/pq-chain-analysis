---
id: contract-2a1917fa-rotate-signer-before-migrating
format: 2
title: OTC contract's attestor key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the attestor moves to real code; the owner can install a new attestor after a one-day
  delay.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a1917fa3dac1225e0405900fbbb33f45510f974#code
  copies: 1
  admin: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Install a new attestor through the one-day config change before moving the attestor account to real code.
evidence_level: bytecode
checks:
- id: create-loop
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 6024803501614e5a565b90615aca56
  says: the trade creation entry loops over the attestations in calldata and checks each with the attestation routine
    0x5aca
  for:
  - what
- id: attestor-cmp
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 6003546001600160a01b03918216911614
  says: the recovered attestation signer is compared with the address in slot 3 (attestor)
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-own
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 60015afa1561375f57
  says: the contract's own routine calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-main
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 1626ba7e
  absent: true
  says: the contract's own code never calls ERC-1271 isValidSignature
  for:
  - what
- id: attestor
  call: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  fn: attestor()(address)
  is: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  says: the stored attestor key at the block
  for:
  - evidence-1
  - what
- id: attestor-eoa
  code: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  is: empty
  says: the attestor (also the owner) has no code
  for:
  - evidence-1
- id: owner
  call: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  fn: owner()(address)
  is: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  says: the owner at the block is the same address as the attestor
  for:
  - justification
- id: owner-eoa
  nonce: '0xed0ecdcd25996aa2eabed7dffdd084aa2a9ddb48'
  is: 24
  says: 'the owner key has sent transactions: it is live'
  for:
  - justification
- id: propose
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 6001546001600160a01b0316330361263e576064841161262f5780158015612627575b61261857620151806001600160401b03421601
  says: the config proposal (0xb8100838) requires the caller to be the owner in slot 1 and sets its earliest application
    to now plus 86,400 seconds
  for:
  - action
  - justification
  - what
- id: applyconfig-guard
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 6001546001600160a01b03163303613a55576040516140b58161485d565b6005
  says: applyConfig (0x5045f6ed) requires the caller to be the owner in slot 1 before reading the pending config
  for:
  - action
  - justification
- id: applyconfig-eta
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 516001600160401b031642106141b4575f6005819055600655
  says: applyConfig reverts until the pending config's time has passed, then clears the pending slots 5 and 6
  for:
  - action
- id: applyconfig-writes-3
  bytecode: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  has: 600380546001600160a01b03191691909416908117909355
  says: applyConfig overwrites slot 3 (the attestor) with the pending value
  for:
  - action
  - justification
  - what
- id: timelock
  call: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  fn: CONFIG_TIMELOCK()(uint256)
  is: '86400'
  says: a config change waits one day
  for:
  - action
  - justification
- id: not-paused
  call: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
- id: tx-create
  tx: '0x621ff619d96758c8524498a6f6606e52f0b9bc134cf829d59c996aece9d7ffd3'
  to: '0x2a1917fa3dac1225e0405900fbbb33f45510f974'
  ok: true
  says: a trade creation (0xed2ba740) succeeded at block 26,328,638
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a1917fa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trade contract (bytecode evidence, candidate): both ways of creating a trade check
    one attestation per wallet, ECDSA-signed by the stored attestor (slot 3), with no ERC-1271 path. The owner (the
    same account, no code) can install a new attestor through a config proposal and applyConfig after one day. Migration
    notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW); the filed claim about the guardian was wrong.
    The first author proposed a question; the refuter found the attestor, and a redo author wrote this card, which
    a fresh refuter accepted on every part. Per-record party signatures checked by the delegate library are a possible
    separate issue, named in ruled_out.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x5aca reverts 0xbe8d80f6 unless the recovered signer is nonzero and equals slot 3 (attestor); owner-only propose plus applyConfig after 86,400 s rewrites slot 3; not paused, recent create succeeded"
  claims: "b14d9c05e272f01f6c6e3701b4fed8b110dd4f728a6232abe63a77110a5d9f3e"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode patterns, calls and a recent successful trade settle it: attestations recover the stored attestor, replacement runs through a one-day owner timelock, and the path is open."
  claims: "b14d9c05e272f01f6c6e3701b4fed8b110dd4f728a6232abe63a77110a5d9f3e"
related: []
---

## What happens

This OTC contract creates a trade only when each wallet attestation is signed by its stored attestor key, checked with ECDSA. If that key's account moves to real code, no new trade can be created until the owner installs a new attestor; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2a1917fa3dac1225e0405900fbbb33f45510f974#code) recovers each attestation signer and compares it with the stored attestor, an account without code.
- A [trade creation](https://etherscan.io/tx/0x621ff619d96758c8524498a6f6606e52f0b9bc134cf829d59c996aece9d7ffd3) succeeded recently, and the contract is not paused.

## Reviewer notes

### Mechanism

Unverified code. createTrade-like entry 0xed2ba740 (dispatch to 0x0741) loops over the wallet attestations in calldata and runs each through 0x5aca; a second path (0x2996-0x29f0) runs four attestations the same way. 0x5aca checks a deadline against TIMESTAMP (0x5add), hashes the attestation (WALLET_ATTESTATION_TYPEHASH), recovers the signer with the contract's own routine (0x582c, then 0x5df5, single ecrecover STATICCALL with all gas at 0x5ef7) and at 0x5b76-0x5b87 requires it to equal slot 3 (attestor()), else reverts 0xbe8d80f6. The attestor is replaced by the owner (slot 1): 0xb8100838 (0x24ce owner check) stores a pending config with eta TIMESTAMP + 86,400; applyConfig 0x5045f6ed (owner check at 0x4098) requires the eta to have passed (0x4117) and writes the pending attestor into slot 3 (SSTORE at 0x4171). Owner and attestor are the same EOA 0xed0e...db48 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: the contract's own code has no isValidSignature selector (0x1626ba7e absent); the delegated library 0x5109...a6f1, which does ask ERC-1271, handles only the per-party trade signatures.
- Ruled out: the old claim that the guardian (slot 2, setGuardian) signs: it is read only by guardian(), setGuardian and pause(); the stored signer is the attestor (slot 3).
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (PUSH1 1 GAS STATICCALL at 0x5ef7).
- Ruled out: a breakage by the change alone: the attestor has no code at the block, so its signatures still recover under EIP-8151.
- Ruled out: an unused implementation: the address is not a proxy implementation, holds its own state and was called 30 times in 90 days.
- Ruled out: separate possible issue, not folded in: records of mapping slot 7 are advanced by plain-ECDSA signatures of per-record parties (selectors 0xf978b1ab, 0x3be2fdb4, 0x67696d88) with no ERC-1271 path; who those parties are and whether an open record exists needs logs, so the reader may file it as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
