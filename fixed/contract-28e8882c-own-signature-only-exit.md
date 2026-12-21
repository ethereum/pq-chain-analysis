---
id: contract-28e8882c-own-signature-only-exit
format: 2
title: Users whose accounts take real code can no longer withdraw by signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code before acting; one fixed address can still sweep
  the funds.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 34148
  basis: held
activity:
  txs_90d: 426
impact: liveness
evidence_level: bytecode
checks:
- id: cline
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 4974206973206e6f742076616c696420726170696420436c696e652120
  says: the code holds the revert text raised when the recovered signer is not the caller
  for:
  - evidence-1
  - justification
  - what
- id: sel-dep
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 63336d477f
  says: the signed deposit function is in the code
  for:
  - what
- id: sel-w1
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 636f1076a9
  says: a signed withdrawal function is in the code
  for:
  - what
- id: sel-w2
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 637be8f3c7
  says: a signed withdrawal function is in the code
  for:
  - what
- id: sel-w3
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 63973cbcd8
  says: a signed withdrawal function is in the code
  for:
  - what
- id: sel-sweep
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 6351ceceb9
  says: the sweep function is in the code
  for:
  - what
- id: admin
  bytecode: '0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9'
  has: 73110b50dd796a66131cea7973d4ffd68cd681889e33
  says: the code compares the caller with a fixed address
  for:
  - justification
  - what
- id: adminkey
  code: '0x110b50dd796a66131cea7973d4ffd68cd681889e'
  is: empty
  says: the fixed address is a key account with no code at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28e8882c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified contract (decompiled): deposits and withdrawals take only a signature that must recover
    to the caller''s own address, so a user whose account takes real code is refused; an EIP-7702 delegation keeps
    working. No oracle signer is involved, so this is not a key to rotate: moved to own-signature-only-exit (PQ-16),
    INFORMATIONAL, from the old LOW, a candidate on bytecode evidence. A fixed address in the code (0x110b50dd,
    no code) can sweep its tokens and ETH with no user signature; who holds it, whose the 34k is and so the action
    stay open. The real transaction replays under EIP-8151. The refuter agreed. The model check rejected a sentence
    of the notes that called the caller gate an allow flag every caller needs; the reader corrected it (the gate
    reverts only when the slot 1 switch is on, and it is off at the block).'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed deposit and withdrawals require ecrecover to return the caller (revert text in code, unflagged EOA reaches that check); no ERC-1271; fixed 0x110b... sweep with no user signature"
  claims: "e309411a03543a1236c52b1d36b67e968a14d5a1ecec1e61e3a7e702ba3df34a"
related: []
---

## What happens

This contract lets users deposit and withdraw only with a signature that must recover to the caller's own address. A user whose account takes real code is refused; an EIP-7702 delegation keeps working. One fixed address can still sweep its tokens and ETH.

## Evidence

- The [contract code](https://etherscan.io/address/0x28e8882c7e23bc5e3b94c64df34b6e45738a14b9#code) reverts "It is not valid rapid Cline!" when the recovered signer is not the caller.

## Reviewer notes

### Mechanism

Unverified code; read from a decompilation. The deposit (0x336d477f) and the three withdrawal functions (0x6f1076a9, 0x7be8f3c7, 0x973cbcd8) each pass a caller gate ("No contract calls allowed") that reverts only when a switch in slot 1 is on and the caller has code and is not allowlisted (slot 1 is 0 at the block, so the gate is off), then require a 65-byte signature and that ecrecover returns msg.sender, else revert "It is not valid rapid Cline! ". Under EIP-8151 a caller with real code recovers to zero and is refused. In the two-week trace window all 17 recoveries returned the transaction sender. Function 0x51ceceb9, callable only by the address 0x110b50dd796a66131cea7973d4ffd68cd681889e hard-coded in the code (no code, nonce 2 at the block), moves a token balance out and sends the contract's ETH to that address, without a user signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's claim that withdrawals are signed by an oracle key: every recovery is compared with msg.sender (the decompilation, and 17 of 17 window recoveries equal the sender); the oracle only sets allowlist entries, so the root issue is the user's own signature, not a rotatable signer.
- Ruled out: an ERC-1271 path: none appears in the decompiled signed functions.
- Ruled out: a break with nobody migrating: the dossier's replay of 0xaec517bb... succeeds under EIP-8151 alone.

### Questions

- Whose are the USDT and ETH the address holds: users' deposits or the operator's? The decompilation does not settle it.
- Who holds 0x110b50dd796a66131cea7973d4ffd68cd681889e, and does its sweep pay users back?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
