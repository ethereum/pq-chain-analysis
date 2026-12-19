---
id: contract-40056d11-rotate-signer-before-migrating
format: 2
title: Signed intents stop if the intent signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  code: bytecode
  code_url: https://etherscan.io/address/0x40056d114c87689e1724d8d19f3c75e2fff0e6ce#code
  copies: 2
  family: b41f3aa06df33054c8de19270334c0b7
  upgradeable: 'no'
  admin: '0xfc4039b80825bea00434b4579482bc214f0ba8fe'
value:
  usd: 176
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner replace the intent signer with setIntentSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-load
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b6004545f906001600160a01b031661
  says: the signature routine loads the stored intent signer from slot 4
  for:
  - evidence-1
  - justification
  - what
- id: cmp-eq
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b6001600160a01b031614
  says: the recovered address is masked and compared for equality with that stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert1
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b610666838383610ffb565b61068357604051638baa579f60
  says: the first signed function reverts with InvalidSignature when the routine returns false
  for:
  - evidence-1
  - what
- id: revert2
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b610d2c838383610ffb565b610d4957604051638baa579f60
  says: the second signed function reverts with InvalidSignature when the routine returns false
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - what
- id: no1271-legacy
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - what
- id: sel-set
  selector: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  fn: setIntentSigner(address)
  says: the code dispatches setIntentSigner(address)
  for:
  - action
  - evidence-2
- id: set-body
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b61088a610f89565b6108938161109e565b5056
  says: setIntentSigner runs the owner check at 0x0f89, then the writer at 0x109e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-gate
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b5f546001600160a01b0316331461096657
  says: the check at 0x0f89 requires msg.sender to equal the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-store
  bytecode: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  has: 5b600480546001600160a01b0319166001600160a01b038316908117909155
  says: the writer stores the new address in slot 4, the intent signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  fn: intentSigner()(address)
  is: '0xe0870f93dddc8c442c29d9363e0915a8e5644d56'
  says: the stored intent signer at the block
  for:
  - what
- id: signer-code
  code: '0xe0870f93dddc8c442c29d9363e0915a8e5644d56'
  is: empty
  says: the intent signer has no code at the block, so it signs today
  for:
  - what
- id: owner
  call: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  fn: owner()(address)
  is: '0xfc4039b80825bea00434b4579482bc214f0ba8fe'
  says: the owner who can call setIntentSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xfc4039b80825bea00434b4579482bc214f0ba8fe'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xfc4039b80825bea00434b4579482bc214f0ba8fe'
  is: 6
  says: the owner has sent 6 transactions, so it is a live key
  for:
  - action
  - evidence-2
- id: paused
  call: '0x40056d114c87689e1724d8d19f3c75e2fff0e6ce'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40056d11, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract read from bytecode: two deposit functions (0x0c4cd7b3, 0xb6f15362) recover
    a signature and compare it with the intent signer stored in slot 4, an account without code, reverting on a
    mismatch; no ERC-1271 path. Only setIntentSigner writes slot 4, gated on the owner, a live account without code;
    not paused. A signer that takes real code stops those deposits until replaced: PQ-17, INFORMATIONAL (was LOW),
    liveness. Candidate on bytecode evidence; whose open. My correction before the refuter: the author left the
    action empty because the key holder is unknown; the owner can rotate the key whoever holds it, so I added that
    action with the setter and owner checks and dropped that question (author''s draft kept as draft-author.json).
    Refuter agreed with the corrected card, no objection.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp-load/cmp-eq and revert1/revert2 tie both intent functions to slot 4; set-body, owner-gate and set-store show the live owner can replace it; paused is false"
  claims: "c86df55c6a300bbeba8856d989538a05dac2d3ba127705062067b479e4f6bcd3"
related: []
---

## What happens

Two functions take a signed intent and revert unless the signature recovers to the stored intent signer, an account without code. If that account takes real code, both refuse every intent until the owner sets a new signer; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- The [bytecode](https://etherscan.io/address/0x40056d114c87689e1724d8d19f3c75e2fff0e6ce#code) recovers with ECDSA, compares the result with the stored intent signer, and reverts on a mismatch.
- Its [setIntentSigner](https://etherscan.io/address/0x40056d114c87689e1724d8d19f3c75e2fff0e6ce#code) is owner-only; the owner is an account without code that has sent 6 transactions.

## Reviewer notes

### Mechanism

Unverified code. Selectors 0x0c4cd7b3 and 0xb6f15362 (b6f15362 accepts ETH) each run a reentrancy guard, a whenNotPaused check (slot 1, byte 20), a check that a caller named in the intent is msg.sender, a deadline against the block timestamp, amount checks and a used-intent mapping (slot 6), then the internal routine at 0x0ffb: it loads slot 4 (the intent signer, also returned by intentSigner()), hashes the intent, recovers the signature through the ecrecover precompile (OpenZeppelin ECDSA shape, all gas forwarded) and returns whether the result equals slot 4. On false both functions revert with InvalidSignature() (0x8baa579f), at 0x0666 and 0x0d2c. setIntentSigner(address) (0x0f1ebfdb) runs the owner check at 0x0f89 (slot 0 == CALLER, else OwnableUnauthorizedAccount), rejects the zero address and writes slot 4. Ownership is Ownable2Step (pendingOwner, acceptOwnership). At the block the intent signer is 0xe0870f93dddc8c442c29d9363e0915a8e5644d56 (no code) and the owner is 0xfc4039b80825bea00434b4579482bc214f0ba8fe (no code, nonce 6).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount to the precompile: the recovery call forwards GAS.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: a proxy: the tool read no proxy and the code holds the logic itself.
- Ruled out: the study's replay of tx 0x6cd8f85a386386af87ed9296654f386b367f3ee74c32ea85c4814552cd77e1cf (handleOps through EntryPoint v0.7) is not in the published replay record, so it is not cited; whether that user operation's own gas limits are tight under EIP-8151 is not settled here.
- Ruled out: the one other address running this code is not described here; this card covers this address only.

### Questions

- What the two signed functions (selectors 0x0c4cd7b3 and 0xb6f15362) release, and whose ETH the contract holds, are read from unverified bytecode only and are not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
