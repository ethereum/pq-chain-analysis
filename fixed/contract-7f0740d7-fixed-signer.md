---
id: contract-7f0740d7-fixed-signer
format: 2
title: 'Three-signer wallet: a signer with real code can send but not co-sign'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless signers move their own accounts to real code; a migrated signer still acts
  as the sending signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f0740d7ff721758303869c542379e26e5050df8'
  code: decompiled
  code_url: code/0xdbc8aefed99b661fa68909c8692bd66efa07a633f059c79398dbc1ee1dc566b9.sol
  copies: 3
  family: f767b566d94bbf9299c2c6f38b528814
  upgradeable: 'no'
value:
  usd: 1909
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Signers: keep at least one co-signing key as a plain or EIP-7702 account, or move the funds out before
  all three take real code.'
evidence_level: bytecode
checks:
- id: len
  storage: '0x7f0740d7ff721758303869c542379e26e5050df8'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three signers
  for:
  - what
- id: sig0
  call: '0x7f0740d7ff721758303869c542379e26e5050df8'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x023d3aebc6860665b51e06e1ba888f1fe53a17f5'
  says: signer 0
  for:
  - action
  - what
- id: sig1
  call: '0x7f0740d7ff721758303869c542379e26e5050df8'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x45ff9e0498f4bd566f30925ca8ee1687fad98764'
  says: signer 1
  for:
  - action
  - what
- id: sig2
  call: '0x7f0740d7ff721758303869c542379e26e5050df8'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xf55a62335530bcc7294df088164a43a82e6750af'
  says: signer 2
  for:
  - action
  - what
- id: n0
  code: '0x023d3aebc6860665b51e06e1ba888f1fe53a17f5'
  is: empty
  says: signer 0 has no code
  for:
  - justification
- id: n1
  code: '0x45ff9e0498f4bd566f30925ca8ee1687fad98764'
  is: empty
  says: signer 1 has no code
  for:
  - justification
- id: n2
  code: '0xf55a62335530bcc7294df088164a43a82e6750af'
  is: empty
  says: signer 2 has no code
  for:
  - justification
- id: tx
  tx: '0x91ec09d8eff71abc8c595ae3ce9e6d58876af8b0c7023cf398c1c053f9ce1a85'
  to: '0x7f0740d7ff721758303869c542379e26e5050df8'
  ok: true
  says: a transfer sent by signer 1, recovering signer 0
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x7f0740d7ff721758303869c542379e26e5050df8'
  has: 5afa
  says: the recovery is a STATICCALL with all remaining gas
  for:
  - what
- id: nosetter
  selector: '0x7f0740d7ff721758303869c542379e26e5050df8'
  fn: setSafeMode()
  says: safe mode is the only setting a signer can change
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7f0740d7, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Re-rated HIGH to INFORMATIONAL, PQ-17 (first settled as PQ-19; the reader converted it before filing
    after the PR #36 verifier rejected PQ-19 for this family twice: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 excludes). Refuter agreed with the mechanism.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: the send functions 0x97f6c448 and 0x98f44b9a (code/0xdbc8aefed99b661fa68909c8692bd66efa07a633f059c79398dbc1ee1dc566b9.sol:56,109) require the caller to be a signer (:65,114) and recover a second signer's 65-byte signature (:67,116); that co-signer's wallet vouches, called first in the sending signer's transaction; the destination is an argument."
related: []
---

## What happens

This wallet has three fixed signers; a transfer is sent by one signer and carries an ECDSA signature of another. A signer whose account takes real code can still send but no longer co-sign; an EIP-7702 delegation keeps working. Funds lock only once all three take real code.

## Evidence

- [A transfer](https://etherscan.io/tx/0x91ec09d8eff71abc8c595ae3ce9e6d58876af8b0c7023cf398c1c053f9ce1a85) sent by signer 0x45ff…8764 with a signature of signer 0x023d…17f5.

## Reviewer notes

### Mechanism

Unverified BitGo-style wallet. Storage slot 0 is a signer array of length 3 (signers(0..2) at the block, all without code). The send functions (selectors 0x97f6c448, 0x98f44b9a) require the caller to be a signer (CALLER then the isSigner routine at 0x582) and recover a second signer from a 65-byte signature through the precompile with all remaining gas (GAS STATICCALL), so no fixed gas. The only SSTORE outside the sequence window sets safe mode; no function writes the signer array. In tx 0x91ec09d8 the caller is signer 1 and the address recovered is signer 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas to the precompile: the recovery call forwards GAS.
- Ruled out: a signer setter: none of the selectors writes slot 0 (decompiled reading).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
