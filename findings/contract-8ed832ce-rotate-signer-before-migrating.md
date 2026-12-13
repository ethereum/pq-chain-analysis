---
id: contract-8ed832ce-rotate-signer-before-migrating
format: 2
title: HyperSwap publisher's attestor must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the attestor's account takes real code; the owner can then set a new attestor key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ed832ced651aa0684bab220652f433863f2e109'
  code: bytecode
  code_url: https://etherscan.io/address/0x8ed832ced651aa0684bab220652f433863f2e109#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80b54a01ec2b771b3479e0b0b58aa9db51a674ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Before the attestor's account takes real code, rotate to a new attestor and executor that have no code and
  no delegation.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 60015afa
  says: the code calls the ecrecover precompile with all available gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 6005546001600160a01b03908116911603610fa057
  says: the recovered address is compared with the address in slot 5 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: attestor
  call: '0x8ed832ced651aa0684bab220652f433863f2e109'
  fn: attestor()(address)
  is: '0xf8531e5ae9971a918e2a342c4812eef0a68a42b1'
  says: the stored attestor key is set at the block
  for:
  - evidence-1
  - what
- id: attestor-slot
  storage: '0x8ed832ced651aa0684bab220652f433863f2e109'
  slot: '0x5'
  is: '0x000000000000000000000000f8531e5ae9971a918e2a342c4812eef0a68a42b1'
  says: slot 5, which the signature is compared with, holds the attestor
  for:
  - notes
- id: exec
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 60081c6001600160a01b0316330361101e57
  says: the publish path reverts unless the caller is the executor stored in slot 4
  for:
  - what
- id: domain
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 48797065725377617020686f6c646572207075626c6973686572
  says: the code carries the EIP-712 domain name 'HyperSwap holder publisher'
  for:
  - what
- id: no1271
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: rotate
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 60a01b6005541617600555
  says: the rotation function writes a new attestor into slot 5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 61106161151c565b602435906001600160a01b03821680830361013d5760443590611082611692565b
  says: the rotation function's entry calls the routine at 0x1692
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner-body
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 5b5f546001600160a01b031633036112d557
  says: the routine at 0x1692 reverts unless the caller is the owner in slot 0
  for:
  - notes
- id: owner
  call: '0x8ed832ced651aa0684bab220652f433863f2e109'
  fn: owner()(address)
  is: '0x80b54a01ec2b771b3479e0b0b58aa9db51a674ed'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x80b54a01ec2b771b3479e0b0b58aa9db51a674ed'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-live
  nonce: '0x80b54a01ec2b771b3479e0b0b58aa9db51a674ed'
  min: 31
  says: the owner has sent transactions
  for:
  - notes
- id: attestor-eoa
  code: '0xf8531e5ae9971a918e2a342c4812eef0a68a42b1'
  is: empty
  says: the attestor has no code yet
  for:
  - notes
- id: rot-tx
  tx: '0x58303714f75081e25da7ff7feeb3e8a041b89c727c509fd91730093bc4492ffb'
  to: '0x8ed832ced651aa0684bab220652f433863f2e109'
  ok: true
  says: the owner's rotation call that set the current executor and attestor succeeded
  for:
  - action
  - evidence-2
- id: nocode-keys
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 5b90503b1515856110de565b843b1515
  says: the rotation function checks the code size of the new keys
  for:
  - action
  - what
- id: not-paused
  call: '0x8ed832ced651aa0684bab220652f433863f2e109'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: expiry
  storage: '0x8ed832ced651aa0684bab220652f433863f2e109'
  slot: '0x6'
  is: '0x000000000000000000000000000000000000000000000000000000006b01dd6a'
  says: the publication expiry is 1,795,284,330, after the block's time
  for:
  - what
- id: expiry-check
  bytecode: '0x8ed832ced651aa0684bab220652f433863f2e109'
  has: 60065442101561077f56
  says: publishing requires the block time to be below the expiry in slot 6
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ed832ce-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified HyperSwap holder publisher: a publication from the executor passes only with a signature
    recovering to the attestor key in slot 5, no ERC-1271 path; the owner, a live account, rotates keys and expiry.
    A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Reader''s correction after the
    first refuter''s objection: the card said an EIP-7702 delegation keeps working, but rotation refuses any new
    key with code, a delegation included, and each rotation sets an expiry the owner must renew; I rewrote What
    happens and the action with the existing nocode-keys and expiry checks. A second refuter agreed with the corrected
    card.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "640573a93bd7e18138dc0477604d5c6a36248dfb3b9f5abe428ceb25b9ecd344"
related: []
---

## What happens

This publisher takes a publication from its executor only with a signature recovering to the stored attestor key. If that account takes real code, publishing stops until the owner sets a new attestor, which must have no code, not even a delegation. Each rotation sets an expiry the owner must renew.

## Evidence

- The [contract code](https://etherscan.io/address/0x8ed832ced651aa0684bab220652f433863f2e109#code) recovers the signer with ecrecover and rejects a publication whose signer is not the stored attestor.
- The owner [set the current executor and attestor](https://etherscan.io/tx/0x58303714f75081e25da7ff7feeb3e8a041b89c727c509fd91730093bc4492ffb) with the rotation function, which only the owner can call.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The publish function (selector 0x83e46ca9) reverts when paused, when the block time is not below the expiry in slot 6, or when the caller is not the executor (slot 4 shifted by 8 bits). It builds an EIP-712 digest (domain name 'HyperSwap holder publisher'), recovers the signer with OpenZeppelin-style tryRecover (ecrecover precompile, all gas forwarded), and reverts unless the recovered address equals the attestor in slot 5. There is no ERC-1271 call anywhere in the code. Function 0x7aef3758(executor, attestor, expiry) starts with the owner check (slot 0 equals caller), refuses new keys that are zero, equal to each other, the owner, the pending owner or the contract, or that have code (EXTCODESIZE must be zero, so a delegated account cannot be set either), requires an expiry within 30 days, then writes slot 5, slot 4 and slot 6 and increments the policy epoch (slot 7). The owner, an EOA that has sent 31 transactions, used it at block 26,414,990 to set the current executor and attestor with an expiry about three days after the pinned block; publication stops at that expiry unless the owner calls it again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector occurs in the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL), so the price change alone breaks nothing.
- Ruled out: a key already unset or a contract: the attestor is set and has no code at the block; the owner has no code and is live.
- Ruled out: a closed path: the contract is not paused and the expiry in slot 6 is after the block time; the executor has never sent a transaction, so the signed path has not been used yet under the current keys.
- Ruled out: a rechecked signature: the attestor's signature is consumed at once by the executor's call, not held by a third party for a later check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
