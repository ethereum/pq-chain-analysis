---
id: contract-2efb2477-signed-shortcut-lost
format: 2
title: Signed relayed batches stop for this account if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the account takes real code; its own transactions still make the same calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc'
  code: bytecode
  code_url: https://etherscan.io/address/0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc#code
  copies: 10
  family: 26fd20a6ce8e78b751076653374d7a9c
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Make calls with the account's own transactions, not signed relayed batches, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc'
  is: delegation
  target: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  says: the account holds an EIP-7702 delegation to the delegate code
  for:
  - evidence-2
  - what
  - whose
- id: donor-gate
  bytecode: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  has: 7f000000000000000000000000deadc0dec18f9f380c7c272e366a5e0b32aa1eff73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16036100da576100d561029e565b
  says: the fallback sends a call from the relayer 0xdeadc0de to the batch routine
  for:
  - evidence-2
  - what
- id: dispatcher-gate
  bytecode: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  has: 7f000000000000000000000000efc0f6f6e73915bdd816b4881c204999b7e200ab73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16036101365761013561031b565b
  says: the fallback runs the listed calls when the caller is the delegate contract itself
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  has: 5b6001868285856040515f8152602001604052604051611df89493929190613332565b6020604051602081039080840390855afa
  says: a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: recover-cmp
  bytecode: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  has: 5b8173ffffffffffffffffffffffffffffffffffffffff166119c96119bf86611b97565b8660800151611c75565b73ffffffffffffffffffffffffffffffffffffffff1614611a2157816040517f
  says: the recovered signer of the intent's signature must equal the intent's account, else the batch reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call-target
  bytecode: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  has: 5f5f825f015173ffffffffffffffffffffffffffffffffffffffff16858581518110
  says: the batch then calls the intent's account (its first field) with the listed calls
  for:
  - evidence-1
  - what
- id: fallback-refuses
  call: '0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc'
  data: '0x12345678'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x3e6a437e'
  says: a call from any other address to the account's fallback is refused
  for:
  - evidence-2
- id: used-once
  call: '0xefc0f6f6e73915bdd816b4881c204999b7e200ab'
  data: '0x82231b260000000000000000000000002efb2477391e5abaac681f2450a5e8d4c6ff0fdc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the delegate contract''s stored nonce for this account is 1: one signed batch has run'
  for:
  - evidence-3
- id: nonce
  nonce: '0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc'
  is: 17
  says: 'the account''s nonce is 17: its key is in use'
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2efb2477, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the account does not refuse everyone else; only its fallback does. It answers anyone
    on its view functions and accepts empty calls, and the relayer alone can sweep its whole ETH balance (0x5d6fefc6).
    It should say: its fallback runs calls only for the relayer and the delegate contract. (the card was edited
    after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified code at 0xefc0f6f6: the relayer 0xdeadc0de submits batches
    the account signs, recovered with ECDSA and required to be the account; one signed batch has run. If the account
    takes real code, signed batches stop; its own transactions still make the same calls. Re-rated LOW to INFORMATIONAL
    PQ-19; a candidate on bytecode evidence (the old zkLink note was a template match). Correction after the refuter''s
    objection: evidence-2 said the account refuses calls from anyone but the relayer and the delegate contract;
    only its fallback does (views and empty-data calls answer anyone), so the bullet now says that.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: the account holds an EIP-7702 delegation to 0xefc0f6f6, whose bytecode has the ecrecover call, the signer comparison, the batch call to the account and the relayer and delegate gates; a fallback call from another address reverts; one signed batch is counted; nonce 17. Candidate on bytecode with an open token question; INFORMATIONAL PQ-19 fits."
  claims: "693f5044c2271142160c5c48971d90a065e6c8567ed4e5da84e0a4ced46e9c73"
related: []
---

## What happens

This account delegates to code that runs batches of calls it signs, sent by one relayer through the delegate contract, which checks the signature with ECDSA. If the account takes real code, its signatures stop counting; its own transactions still work, and an EIP-7702 delegation keeps working.

## Evidence

- [The delegate code](https://etherscan.io/address/0xefc0f6f6e73915bdd816b4881c204999b7e200ab#code) recovers the batch signer with ECDSA and requires it to be the account the batch then calls.
- [This account](https://etherscan.io/address/0x2efb2477391e5abaac681f2450a5e8d4c6ff0fdc) runs that code; its fallback runs calls only for the relayer and the delegate contract.
- [The delegate contract](https://etherscan.io/address/0xefc0f6f6e73915bdd816b4881c204999b7e200ab) counts one signed batch already run for this account.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xefc0f6f6. Its fallback sends a call from 0xdeadc0de (the relayer) to a batch routine and a call from 0xefc0f6f6 (the delegate contract itself, acting as dispatcher) to a routine that runs the listed calls; anyone else is refused (error 0x3e6a437e). The batch routine checks a deadline, then for each signed intent (account, nonce, deadline, calls, signature) requires the account to be non-zero, the calls non-empty, the deadline not passed and the nonce equal to the stored one, builds an EIP-712 digest over chain id, the executing address and the caller, recovers the signer through the precompile with all remaining gas (offset 0x1e09), and requires it to equal the intent's account (offset 0x19e0, else 0xd855c4f4). It then calls that account (offset 0xf39), whose fallback runs the calls because the caller is the dispatcher. At the dispatcher, nonces(this account) is 1. The relayer alone can also move the account's ETH (withdrawNative, flushNative), and transferAllToken runs only on a self-call.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at offset 0x1e08).
- Ruled out: an ERC-1271 or code-size path for an account with code: none found beside the recovery in the batch routine.
- Ruled out: the old claim of a zkLink ChangePubKey path: it was a template match and is not the code that runs here.
- Ruled out: under EIP-8151 alone nothing breaks here: the account holds an EIP-7702 delegation, which still recovers.
- Ruled out: other accounts delegating to the same code are their own rows; this card is about this account only.

### Questions

- Does the account hold unpriced tokens? It holds no ETH, but its token balances were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
