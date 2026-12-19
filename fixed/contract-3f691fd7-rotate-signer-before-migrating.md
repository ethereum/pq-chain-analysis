---
id: contract-3f691fd7-rotate-signer-before-migrating
format: 2
title: Withdrawals need the owner's signature; rotate the key before real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can pass ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe#code
  copies: 1
  admin: '0x34ec4b4c444ed2fb6584e53646f5d0756a64f592'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 5b838052039060015afa15610b9e57
  says: a recovered signature comes from a STATICCALL to precompile 1 with all gas
  for:
  - evidence-1
  - justification
  - what
- id: ownercmp
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 5b5f546001600160a01b039081169116036127ae5756
  says: storage slot 0 is compared with the recovered address and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: ownsig
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 6f776e6572207369676e6174757265207265717569726564
  says: the owner-signature path reverts with the text 'owner signature required'
  for:
  - what
- id: selw
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 63e2b00c77
  says: the withdrawal function with selector e2b00c77 is dispatched
  for:
  - what
- id: selr
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 6383a21e1b
  says: the referral withdrawal function with selector 83a21e1b is dispatched
  for:
  - what
- id: refowner
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 5f54611ac0908e90611aaf906001600160a01b0316610b54565b6001600160a01b0390911614611c7f56
  says: in the referral withdrawal, the owner in slot 0 is compared with the second signer argument
  for:
  - what
- id: xfer
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 5b6114526121ca565b6001600160a01b031680156114a3575f80546001600160a01b0319811683178255
  says: transferOwnership calls the owner gate, then writes the new owner to slot 0
  for:
  - action
  - justification
  - what
- id: xferowner
  bytecode: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  has: 5f546001600160a01b031633036121dd57565b63118cdaa760e01b5f523360045260245ffd
  says: the owner gate compares the caller with slot 0 and no signature
  for:
  - action
  - justification
  - what
- id: ownerslot
  storage: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  slot: 0
  is: '0x34ec4b4c444ed2fb6584e53646f5d0756a64f592'
  says: slot 0 holds the owner address
  for:
  - evidence-1
- id: ownercall
  call: '0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe'
  fn: owner()(address)
  is: '0x34ec4b4c444ed2fb6584e53646f5d0756a64f592'
  says: owner() returns that address
  for:
  - action
  - evidence-2
  - what
- id: ownernocode
  code: '0x34ec4b4c444ed2fb6584e53646f5d0756a64f592'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x34ec4b4c444ed2fb6584e53646f5d0756a64f592'
  min: 1
  says: the owner account has sent transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3f691fd7, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: the contract has 0 transactions in 90 days and holds about $1; the card must state
    that it looks dormant and a live owner could restart it; path-closed and whose money could not be checked without
    source'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified withdrawal contract: two withdrawal functions recover an ECDSA signature and compare it
    with the owner in slot 0 (a plain account with transactions); the owner passes ownership on with a direct transferOwnership
    call (shown by simulated calls); holds about 0.0004 ETH, no call in 90 days: INFORMATIONAL PQ-17 notice, candidate
    (unverified, bytecode). Refuter disagreed only on dormancy not stated in the card text (header shows 0 transactions
    in 90 days; same call as ccdea297) and could not check path-closed and value-whose without source; no sentence
    false. The referral withdrawal also needs the referral''s own signature: a separate matter left in ruled-out,
    not rated. whose null.'
related: []
---

## What happens

Its two withdrawal functions require a signature from the owner's key. An owner account that takes real code stops counting; an EIP-7702 delegation keeps working. The owner can pass ownership to a new key with a direct call.

## Evidence

- [Contract code](https://etherscan.io/address/0x3f691fd7780e0d1d5cde5dc8ffbd2ff7fd05a8fe#code) recovers a signature and compares the result with the owner stored in slot 0.
- [Owner account](https://etherscan.io/address/0x34ec4b4c444ed2fb6584e53646f5d0756a64f592) has no code at the block and has sent transactions.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode (disassembled; a decompiler used as a lead). Selector e2b00c77 (6 arguments, last one a signature) pays a balance kept per recipient and token to the recipient; the signed hash starts with the text DEPOSITOR_WITHDRAW plus chain id and contract address, and the recovered address is compared with storage slot 0 (the Ownable owner); mismatch reverts 'owner signature required'. Selector 83a21e1b (referral withdrawal) takes two signatures: signer1 must equal the referral named in the call, signer2 must equal the owner. Both go through one routine: STATICCALL to precompile 1 with all gas (no fixed gas), then the compare. No code-size or ERC-1271 branch in that routine. Slot 0 is replaced by f2fde38b (transferOwnership, gated by msg.sender == slot 0, no signature) or cleared by 715018a6 (renounce). At block 26438999 the owner is an account with no code and a transaction count of 26. Under EIP-8151 an owner account with real code recovers nothing, so both withdrawals revert; the owner can still call transferOwnership from that account before or after.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a second path for an owner with code: the routine compares the recovered address with slot 0 and has no other branch.
- Ruled out: Fixed gas (PQ-14): the recovery call passes all remaining gas.
- Ruled out: A direct-call alternative to the withdrawals for the depositor: none seen in the dispatch; the owner-only function f4b47a2c moves funds to a strategy contract, not to depositors.
- Ruled out: Referral withdrawal also needs the referral's own ECDSA signature: a separate own-signature matter for that party, not rated here.
- Ruled out: Proxy or copies: none (no proxy slots, family of one). Dormant: the study found no call to it in the 90 days before the block; it holds 0.0004 ETH.

### Questions

- Whose money do the per-recipient balances hold (depositors', or the operator's)? Not shown by a check; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
