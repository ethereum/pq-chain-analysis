---
id: contract-333c9f5e-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims work until the stored signer's account takes real code; the live owner can install a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8#code
  copies: 5
  family: 4b06462ebb2f093fd4b216b68d40ba1a
  upgradeable: 'no'
  admin: '0x40da98ff66fab7e68c5b8eeae691c97aa272046f'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Install a new signer with setNewSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  has: 600093849182805260015afa15614f3757
  says: the recovery calls precompile 0x01 with all remaining gas
  for:
  - justification
  - what
- id: cmp
  bytecode: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  has: 565b8380600354169116036112d25787
  says: the recovered address is compared with storage slot 3 and the call reverts on a mismatch
  for:
  - justification
  - what
- id: setter
  bytecode: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  has: 6003546001600160a01b038082169216908183148015613f24575b613f12576001600160a01b0319168117600355
  says: setNewSigner writes the new signer address to slot 3
  for:
  - action
  - justification
- id: guard
  bytecode: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  has: 5b6000546001600160a01b0316330361039f57
  says: the guard setNewSigner runs first reverts unless the caller is the address in slot 0
  for:
  - action
  - justification
- id: sel-set
  selector: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  fn: setNewSigner(address)
  says: setNewSigner is in the dispatcher
  for:
  - action
- id: sel-claim
  selector: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  fn: claimTokens(address,uint256,address,bytes)
  says: claimTokens, which takes a signature, is in the dispatcher
  for:
  - what
- id: signer
  storage: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  slot: '0x3'
  is: '0x000000000000000000000000193c57cb70882ce2d298a34b98f8d7dbaadb6ad8'
  says: slot 3 holds the signer
  for:
  - evidence-1
  - what
- id: nocode
  code: '0x193c57cb70882ce2d298a34b98f8d7dbaadb6ad8'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: owner
  storage: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  slot: '0x0'
  is: '0x00000000000000000000000040da98ff66fab7e68c5b8eeae691c97aa272046f'
  says: slot 0 holds the owner
  for:
  - justification
- id: ownercode
  nonce: '0x40da98ff66fab7e68c5b8eeae691c97aa272046f'
  min: 43
  says: the owner is a live account that sends transactions
  for:
  - justification
- id: tx-claim
  tx: '0xb56e6acc3cebe2c86bd948f51c8eb65cbed973bb5ab9806ac10dd68d4dd7f6a0'
  to: '0x333c9f5e2590dcdfcdfedf2e41023d7effaf44e8'
  ok: true
  says: a claim to this contract succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-333c9f5e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: five signed functions (claimTokens among them) accept only a signature
    recovering to the signer in slot 3 (no code, never sent a transaction); the owner in slot 0 (live, EIP-7702
    delegation) can replace it with setNewSigner. Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). Claims
    are live: a changed claim reaches the check and reverts NotAllowedToClaim. Holds 2.83 USDC. Candidate on bytecode
    evidence. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec/cmp: claims require recovered == slot 3 signer 0x193c\u20266ad8 (no code); setNewSigner guarded by slot 0 owner, a live key; tx-claim succeeded"
  claims: "c9242b5937f994d6b41a2f64b083f99c7504823101a233eb93fd511c68805368"
related: []
---

## What happens

This contract releases token claims when a request carries an ECDSA signature from one signer kept in storage. If that signer's account takes real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [A claimTokens call](https://etherscan.io/tx/0xb56e6acc3cebe2c86bd948f51c8eb65cbed973bb5ab9806ac10dd68d4dd7f6a0) on 2026-10 succeeded with the stored signer's signature.

## Reviewer notes

### Mechanism

Unverified bytecode. The recovery helper calls precompile 0x01 with all remaining gas (offset 20236: PUSH1 1, GAS, STATICCALL). Its result is masked to an address and compared with storage slot 3 (offset 9017: SLOAD 3, AND, SUB, JUMPI to the revert path); the same compare against slot 3 appears at five sites. Slot 3 holds 0x193c57cb...6ad8, an account with no code, the address the latest claimTokens transactions recovered. setNewSigner (0x0f9c5d9e) first runs the guard at 0x4307 (slot 0 must equal CALLER, else revert), then refuses the current value and writes the new address to slot 3 (offset 16052) and emits an event. Slot 0, the owner, is 0x40da98ff...046f, an EOA with an EIP-7702 delegation and nonce 43. PUSH20 constants: none. PUSH32 constants: event topics, the string 'SafeERC20: low-level call failed', and the address 0xe9da5e99bff48e2b1467ee72621575e2f72ab3f4 (twice); no signature path compares the recovered address with any of them.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas budget for the recovery: the call forwards GAS (offset 20236).
- Ruled out: a dead owner: slot 0 is an EOA with nonce 43 and an EIP-7702 delegation, so it can call setNewSigner.
- Ruled out: the signer acting by a direct call for the same act: the signature is the claimant's authorisation, and the signer has no call of its own that releases a claim (no CALLER compare with slot 3 found).

### Questions

- Which project runs this contract: no verified source or label names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
