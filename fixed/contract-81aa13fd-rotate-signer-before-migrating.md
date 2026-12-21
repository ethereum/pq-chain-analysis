---
id: contract-81aa13fd-rotate-signer-before-migrating
format: 2
title: Payment contract owner must hand over its signing key before taking real code
status: candidate
severity: INFORMATIONAL
justification: Payments stop if the owner's account takes real code; the owner can first move ownership to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  code: bytecode
  code_url: https://etherscan.io/address/0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3babc9bf0265e10072cdb563bf240074bb194f2a'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a new signing key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 60015afa
  says: the code calls the signature-recovery precompile, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: ownercmp
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 5b5f546001600160a01b03908116911603611a6057
  says: the recovered address is compared with the address in storage slot 0, jumping to the failure branch at 0x1a60
    when they differ
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: invalidsig
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 5b60405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the failure branch reverts with the reason "Invalid signature"
  for:
  - evidence-1
  - what
- id: slot0
  storage: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  slot: '0x0'
  is: '0x0000000000000000000000003babc9bf0265e10072cdb563bf240074bb194f2a'
  says: storage slot 0 holds the owner's address
  for:
  - evidence-1
  - what
- id: owner
  call: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  fn: owner()(address)
  is: '0x3babc9bf0265e10072cdb563bf240074bb194f2a'
  says: owner() returns the same address
  for:
  - action
  - what
- id: ownercode
  code: '0x3babc9bf0265e10072cdb563bf240074bb194f2a'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x3babc9bf0265e10072cdb563bf240074bb194f2a'
  min: 252
  says: the owner's key has sent at least 252 transactions, so it is live
  for:
  - notes
- id: transfer
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 6100c8612068565b6001600160a01b031680156101185781546001600160a01b0319811682178355
  says: transferOwnership runs the owner check, refuses the zero address and writes the new owner into slot 0
  for:
  - action
  - justification
  - what
- id: transfersel
  selector: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - notes
- id: onlyowner
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 5b5f546001600160a01b0316330361207b57
  says: the owner check compares slot 0 with the caller and reverts otherwise
  for:
  - action
  - what
- id: no1271
  bytecode: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: tx
  tx: '0xf1a0a7503fa83144a3363413b54d07765f0ca6862eede598c925964867453419'
  to: '0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4'
  ok: true
  says: a signed payment to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81aa13fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: after the owner''s account takes code, the empty recovery reads as address zero and payments
    revert with the custom error ECDSAInvalidSignature() before the owner comparison, not with "Invalid signature";
    the sentence should say every payment reverts, without naming that reason (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payments contract: a payment runs only with the owner''s ECDSA signature; the owner
    (live EOA) can transferOwnership to a new key first. INFORMATIONAL PQ-17 notice, not LOW. Refuter objected that
    a migrated owner''s payments revert with ECDSAInvalidSignature, not ''Invalid signature'': reader had the wording
    corrected. Bytecode evidence, so a candidate.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both payment selectors reach 0x1477, whose recovered signer is compared with slot 0 (owner 0x3babc9bf, no code) and else reverts Invalid signature; owner-only transferOwnership writes slot 0"
  claims: "b24294025d07bef79473054f657928dbc847468495fd52553ee817ba9787a8d8"
related: []
---

## What happens

This contract processes a payment only when it carries the owner's ECDSA signature. If the owner's account takes real code, its signature no longer recovers and every payment reverts; an EIP-7702 delegation keeps working. The owner can hand ownership to a new key.

## Evidence

- The [code](https://etherscan.io/address/0x81aa13fd75e2c107f6b2664a9de29e917a17e3f4#code) compares the recovered signer with the stored owner and reverts with "Invalid signature" otherwise.
- A [payment](https://etherscan.io/tx/0xf1a0a7503fa83144a3363413b54d07765f0ca6862eede598c925964867453419) went through with the owner's signature; the owner's account holds no code.

## Reviewer notes

### Mechanism

Unverified code. Both payment entry points (selectors 0x115bae85 and 0x2d4ad970) take the reentrancy guard and call one internal check (offset 0x1477). It rejects a processed payment id, hashes the payment fields with the Ethereum signed-message prefix, recovers the signer with precompile 1 forwarding all gas (offset 0x23b8, with the low-s check), loads storage slot 0 (the Ownable owner, which owner() returns) and jumps to the revert "Invalid signature" (offset 0x1a60) when they differ (offset 0x1706); then it checks the chain id and the deadline. transferOwnership (0xf2fde38b) runs onlyOwner (offset 0x2068: slot 0 equals CALLER, else OwnableUnauthorizedAccount), refuses the zero address and writes slot 0 in one step. The owner at the block is an account with no code and nonce 252. An owner that has moved to real code can still call transferOwnership directly, so payments can be restored after the fact; they stop until it does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a direct path without signature: the internal check reads CALLER nowhere; CALLER appears only in onlyOwner and its revert.
- Ruled out: a key that is unset or already code: owner() is an account with no code and nonce 252 at the block.
- Ruled out: copies: the dossier lists no other address with this code, and the address is not a proxy.
- Ruled out: renounceOwnership exists and would end payments for good, but at the block the owner is live.

### Questions

- Whose money is the small balance this address holds (collected fees of the operator, or payments in transit)? The code is unverified, and withdrawFees is a name guessed from its selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
