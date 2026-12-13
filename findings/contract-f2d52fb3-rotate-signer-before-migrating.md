---
id: contract-f2d52fb3-rotate-signer-before-migrating
format: 2
title: BIT NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop if the signer's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615'
  code: bytecode
  code_url: https://etherscan.io/address/0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615#code
  proxy_of: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0007b73c85c6b6e8a05fb612df6550219acb6946'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 610530366004612ef7565b610c4956
  says: the mint selector's entry decodes its arguments and jumps to the mint body at 0x0c49
  for:
  - what
- id: guards
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 5b610c51611bc0565b610c59611bf0565b83421115610c7a57
  says: the mint body first runs the not-paused and reentrancy guards, then the deadline check
  for:
  - what
- id: hash
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 335f8181526007602090815260408083205481517fc61089ff437f25fb3db870894ba3cf1f63ba5dc6b7291052233cecfb12a41a72
  says: the signed struct starts with the caller and the caller's nonce from mapping slot 7
  for:
  - what
- id: recover
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 611c4a92505050565b6001600160a01b031614610d7757604051638baa579f
  says: the recovered address must equal the value loaded from slot 5, else the call reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: slot5
  storage: '0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615'
  slot: '0x5'
  is: '0x19fc28df61b30e26db8bd18b735024072fb15c27'
  says: the stored signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x19fc28df61b30e26db8bd18b735024072fb15c27'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: setter
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 7f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb905f90a3600580546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner emits SignerUpdated and writes the new signer into slot 5
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 5b6110e8611853565b6001600160a01b03811661110f57
  says: setSigner first runs the owner check and refuses the zero address
  for:
  - notes
- id: owner
  call: '0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615'
  fn: owner()(address)
  is: '0x0007b73c85c6b6e8a05fb612df6550219acb6946'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0007b73c85c6b6e8a05fb612df6550219acb6946'
  is: 181
  says: the owner is an account that sends transactions
  for:
  - action
  - justification
- id: paused
  call: '0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  bytecode: '0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90'
  has: 5b610be5611853565b610bed6119b0565b56
  says: unpause runs the owner check, then lifts the pause
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-f2d52fb3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BIT NFT proxy (implementation 0xeaeb78c9, unverified): the only mint checks one stored signer
    (slot 5, 0x19fc28df, no code, never sent a transaction) with ecrecover, no ERC-1271, each signature used in
    the same call. Paused at the block; the owner (no code, 181 transactions) can unpause and replace the signer
    with setSigner; paid mint has supply left (2,610 of 3,333). Re-rated LOW to INFORMATIONAL, PQ-17; candidate
    on bytecode; whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode mint compares ecrecover with slot-5 signer, no 1271; owner unpause and setSigner; state stated: paused, owner can resume, supply left"
  claims: "35c35b338b8c3815ad84605bb5492e48e8bde7e07a686e65740db5d0d586c0be"
related: []
---

## What happens

This BIT NFT contract mints only with a signature from one stored signer key, bound to the buyer, a nonce and a deadline. If the signer's account takes real code, its signatures stop counting and minting stops; an EIP-7702 delegation still works. Minting is paused now; the owner can resume it.

## Evidence

- The [mint code](https://etherscan.io/address/0xeaeb78c900d0c0f7d47c7cf9a00e4d64dbcf2f90#code) recovers the signer with ECDSA and reverts unless it equals the stored signer.
- The [contract](https://etherscan.io/address/0xf2d52fb3d25ee92df08da6ee0275572ca8ba3615#readProxyContract) names its signer and its owner, who alone can replace the signer.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xeaeb78c9. mint (selector 0x65348141) enters at 0x0c49: whenNotPaused (reverts EnforcedPause) and nonReentrant, then a deadline check. It hashes a typed struct with the caller, the caller's nonce (mapping slot 7), the quantity, the deadline and a free flag, makes an EIP-712 digest, recovers it with the ecrecover precompile (all gas forwarded) and compares the result with the address in slot 5 (signer()); a mismatch reverts InvalidSignature (0x8baa579f). Then the nonce increments and the free branch (up to 1,000 in all, one per wallet) or the paid branch (up to five per wallet, paid in the token at imdToken) mints. setSigner (0x6c19e783) checks the OpenZeppelin owner slot, refuses zero, emits SignerUpdated and writes slot 5. unpause (0x3f4ba83a) is owner-only. The owner is an EOA with 181 transactions; the signer is an EOA that never sent one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation, and the only ecrecover call is the one in mint.
- Ruled out: a path closed for good: the contract is paused, but unpause is owner-only and the owner is a live EOA; 2,610 of 3,333 are minted, so the paid branch still has supply (the free branch is full at 1,000).
- Ruled out: a direct mint without a signature: no other selector in the dispatcher mints; seize and ownerSeize only move existing tokens.
- Ruled out: a gas fault: the recovery gets all remaining gas, not a constant.

### Questions

- Who holds the signer key 0x19fc28df61b30e26db8bd18b735024072fb15c27 (the team's server or another service)? It has never sent a transaction.
- When was mint last used, and was the pause meant to end the sale? Logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
