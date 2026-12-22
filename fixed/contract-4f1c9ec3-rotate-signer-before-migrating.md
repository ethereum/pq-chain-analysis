---
id: contract-4f1c9ec3-rotate-signer-before-migrating
format: 2
title: Signed payouts stall until the owner rotates this contract's signer key
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; only the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f1c9ec316ff778edba0a9a4455580a5049c96b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37720fb3c5bd3a3aacd293742aafc90117f5987b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Store a fresh signer with the owner-only key-setting call before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ecdsa-impl
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the payout path verifies signatures with secp256k1 recovery, including the low-s check
  for:
  - evidence-1
  - what
- id: eip712-domain
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x7f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f'
  says: 'the signed message is an EIP-712 typed message: the code contains the EIP712Domain type hash'
  for:
  - evidence-1
  - what
- id: gate-read
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6004546001600160a01b0316610baa'
  says: the payout call reads the signer from storage slot 4 as an address and branches on comparing the recovered
    address with it
  for:
  - evidence-1
  - justification
  - what
- id: gate-counter
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6005548314'
  says: the payout call requires a value from the call to equal the counter stored in slot 5 (1 at the block)
  for:
  - notes
- id: gate-error
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x7f8baa579f00000000000000000000000000000000000000000000000000000000'
  says: the payout call reverts with this custom error when the signer check fails
  for:
  - evidence-1
  - what
- id: rotate-gate
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x5f546001600160a01b0316331461060257'
  says: the key-setting call requires the caller to equal the owner read from storage slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x600480547fffffffffffffffffffffffff0000000000000000000000000000000000000000166001600160a01b038316179055'
  says: the key-setting call merges the new key into storage slot 4
  for:
  - action
- id: rotate-counter
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x60058054905f61066b8361145b565b91905055508060016001'
  says: the key-setting call rewrites the counter in slot 5 that the payout call requires
  for:
  - notes
- id: rotate-nonzero
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6001600160a01b0381166106295760'
  says: the key-setting call refuses a zero key
  for:
  - notes
- id: rotate-other-reverts
  call: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: the key-setting call from any other account reverts with the Unauthorized error
  for:
  - action
  - evidence-2
- id: rotate-owner-works
  call: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  from: '0x37720fb3c5bd3a3aacd293742aafc90117f5987b'
  is: 0x
  says: the same key-setting call succeeds and returns nothing when sent from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-set
  call: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  fn: signer()(address)
  is: '0xa17e58c479d39f920582b1ab1ab1b24601ca4745'
  says: the contract's stored signer is 0xA17E58c479d39f920582B1ab1ab1b24601cA4745
  for:
  - notes
- id: signer-code
  code: '0xa17e58c479d39f920582b1ab1ab1b24601ca4745'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xa17e58c479d39f920582b1ab1ab1b24601ca4745'
  is: 0
  says: the stored signer account has never sent a transaction
  for:
  - notes
- id: owner-code
  code: '0x37720fb3c5bd3a3aacd293742aafc90117f5987b'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: entry-live
  call: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  data: '0x238dafe0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the payout entry's on/off switch is on at the block
  for:
  - notes
- id: paid-before
  storage: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  slot: 7
  is: 11441044694759108
  says: the payout path's cumulative counter is nonzero, so it has paid out before the block
  for:
  - notes
- id: recipient-match
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6001600160a01b038d811691161415'
  says: each claim entry's recorded recipient must equal an address the call carries, or the call reverts
  for:
  - what
- id: helper-check
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x63c1f0808a'
  says: the payout call asks a helper contract (stored in slot 3) to accept each entry's hash with this selector
  for:
  - notes
- id: entry-total
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x805f03610ef8576040517f969bf72800000000'
  says: the payout call reverts with this error when the entries add up to nothing
  for:
  - notes
- id: payout-transfer
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6040515f906001600160a01b038b169083908381818185875af19250'
  says: the payout call sends the total in one call to an address taken from the call, with all gas
  for:
  - what
- id: receive-code
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x6040513481523390'
  says: plain ETH transfers are accepted and emit a deposit event with the sender and amount
  for:
  - what
- id: deposit-tx
  tx: '0x643dc503106e5f9b98198e7da42d95ece0350761c93d5dabc39f2fc37d143115'
  to: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  ok: true
  says: a plain ETH transfer to the contract succeeded in the 90 days before the block
  for:
  - evidence-3
  - what
- id: withdraw-gate
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x5f546001600160a01b0316331461046d57'
  says: the ETH withdrawal call requires the caller to be the owner
  for:
  - evidence-3
  - what
- id: withdraw-tx
  tx: '0xaa70f633d0ade031f5495bd6fd84dbb71e7e7a1694c00624a4038f3393ee6dea'
  to: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  ok: true
  says: an owner-only withdrawal call succeeded in the 90 days before the block
  for:
  - evidence-3
  - what
- id: balance-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  is: 0
  says: the contract held no ETH at the block
  for:
  - evidence-3
- id: erc1271-absent
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x1626ba7e'
  absent: true
  says: the code has no final ERC-1271 signature check
  for:
  - notes
- id: erc1271-legacy-absent
  bytecode: '0x4f1c9ec316ff778edba0a9a4455580a5049c96b8'
  has: '0x20c13b0b'
  absent: true
  says: the code has no legacy ERC-1271 magic either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f1c9ec3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment escrow (5,413 bytes): takes ETH deposits, pays recorded claims through one
    signed call whose EIP-712 signature must recover to one stored signer, and lets the owner withdraw. The stored
    signer is replaceable only by the owner-only key-setting call, which also bumps the per-signature counter; no
    ERC-1271 fallback and no unsigned payout path. Re-rated LOW to INFORMATIONAL: the PQ-17 mechanism is a migration
    notice — payouts stall only if the signer''s account takes real code, and the fix (store a fresh signer before
    that account migrates) is the owner''s unilateral call, verified to succeed from the live owner at the block.
    Card stays a candidate (bytecode evidence) with two open questions: who holds the signer key (its account never
    sent a transaction; presumed live) and which addresses hold recorded claims (event-log records). Both author
    and refuter agree; the refuter independently disassembled the code and found no other payout path. No correction
    to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the payout call recovers to the signer stored in slot 4 with no ERC-1271 alternative, rotation is owner-only and works, and slot 5 reads 1 at the block."
  claims: "b82b87dd2939504147358cbdacb9170c13f4d759a73d0e88d847b12d842cc4b3"
related: []
---

## What happens

The contract takes ETH deposits, pays recorded claims through one signed call, and lets its owner withdraw the balance. The call's signature must recover to one stored signer address. If that signer's account takes real code, the recovery fails and payouts stop until the owner stores a new signer.

## Evidence

- The payout call verifies an EIP-712 signature and reverts unless the recovered address is the stored signer ([code](https://etherscan.io/address/0x4f1c9ec316ff778edba0a9a4455580a5049c96b8#code)).
- Replacing the stored signer is owner-only: the same call reverts for any other sender and succeeds from the owner ([code](https://etherscan.io/address/0x4f1c9ec316ff778edba0a9a4455580a5049c96b8#code)).
- It was funded by a plain transfer and drained by an owner-only withdraw call in the 90 days before the block ([tx](https://etherscan.io/tx/0xaa70f633d0ade031f5495bd6fd84dbb71e7e7a1694c00624a4038f3393ee6dea)).

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode at the block. The payout entry takes an address, a signature, a deadline and a counter, plus claim entries (a key and an amount each). It runs under a re-entry guard (slot 11) behind an on/off switch (slot 6, on at the block). The counter must equal the value stored in slot 5 (1 at the block), and the signature must be over an EIP-712 message (domain with a name hash, a version, chain id and this address). Recovery goes to precompile 0x01 with all gas and a low-s check; the recovered address is compared with the signer stored in slot 4, and a counter or signature mismatch reverts with a custom error. Each entry's hash (with the helper stored in slot 2 and the chain id) must be accepted by the helper stored in slot 3; entries it rejects are skipped. For accepted entries, the recipient record (slot 9) must equal the address the call carries, and totals accumulate per recipient (slot 10) and globally (slot 7, nonzero, so the path has paid out before). The total is then sent out in one call with all gas. The key-setting call requires the caller to be the owner in slot 0, refuses a zero key, merges the new key into slot 4 and bumps the counter in slot 5; at the block it succeeds from the owner and reverts for anyone else. The stored signer is an account with no code and no transactions. Plain ETH transfers are accepted, and the owner can withdraw any amount of the balance to itself; the contract held no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: neither the final selector (0x1626ba7e) nor the legacy magic (0x20c13b0b) appears in the code; the only signature check is the precompile recovery compared with the stored signer.
- Ruled out: An EIP-7702 delegation at the signer keeps working: the change stops recovery only for accounts with real code.
- Ruled out: The study's trace window shows no recoveries for this address; the finding rests on the code, which does recover on the payout path.
- Ruled out: Nothing is locked: the owner-only withdraw call moves the whole balance without any signature, so only the signed payout path stops.
- Ruled out: The helper contracts in slots 2 and 3 take hashes and return digests or verdicts; the change does not touch them.
- Ruled out: The payout call's one-time flag (slot 11) is set and cleared in the same call, a re-entry guard; the switch in slot 6 is on at the block and owner-set, so the path is open.

### Questions

- Who holds the stored signer key? The account has never sent a transaction and the code does not name its holder.
- Which addresses hold recorded claims, and how much? The records are keyed by entry hashes and the amounts and recipients are in event logs this review cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
