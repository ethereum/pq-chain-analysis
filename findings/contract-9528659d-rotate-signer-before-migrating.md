---
id: contract-9528659d-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the trusted signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  code: bytecode
  code_url: https://etherscan.io/address/0x9528659d4ff876a16e36c692ed34a71c03a9cc3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee820458f4ba22590984d1880fd65d1a94aa8e40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: claim
  selector: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  fn: claim(uint256,uint256,uint256,bytes)
  says: the code has the signed claim function
  for:
  - evidence-1
  - what
- id: set
  selector: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  fn: setTrustedSigner(address)
  says: the code has the owner's setter for the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  fn: trustedSigner()(address)
  is: '0x0e4e66165cdab0b0083cf5dfc413c246ddb0b2de'
  says: the trusted signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x0e4e66165cdab0b0083cf5dfc413c246ddb0b2de'
  is: empty
  says: the trusted signer's account has no code today
  for:
  - justification
- id: owner
  call: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  fn: owner()(address)
  is: '0xee820458f4ba22590984d1880fd65d1a94aa8e40'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: token
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 7b9f36a2f331ece03a7483d2713cfd806f9beef2
  says: the reward token is a constant in the code
  for:
  - what
- id: bal
  call: '0x7b9f36a2f331ece03a7483d2713cfd806f9beef2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  is: 347560490843000
  says: the contract holds some of the reward token
  for:
  - what
- id: no1271
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: used
  tx: '0x2bf6d6d4b0cc4ab39929825ec2d6c20b9c959faf9c4d146b6b0ae484a2e4a913'
  to: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  ok: true
  says: a claim that recovered the trusted signer succeeded shortly before the block
  for:
  - what
- id: claim-disp
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 636548b7ae1461017a57
  says: the dispatcher sends the claim selector 0x6548b7ae to 0x017a
  for:
  - evidence-1
- id: claim-body
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b610128610188366004611014565b6104eb56
  says: from 0x017a the claim arguments are decoded and control jumps to the claim body at 0x04eb
  for:
  - evidence-1
  - what
- id: claim-sig
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5f6106216105e68361096a565b86868080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525061099c92505050565b6004549091506001600160a01b0380831691161461065257604051638baa579f60e01b815260040160405180910390fd
  says: claim hashes its data, recovers the signer through 0x099c, and reverts 0x8baa579f unless it equals the address
    in slot 4
  for:
  - evidence-1
  - what
- id: rec-helper
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b5f805f806109aa8686610c7156
  says: the recover helper at 0x099c calls the signature parser at 0x0c71
  for:
  - evidence-1
- id: try-recover
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b5f805f8351604103610ca8576020840151604085015160608601515f1a610c9a88828585610e6e56
  says: 0x0c71 takes a 65-byte signature apart into r, s and v and calls the recovery at 0x0e6e
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 0x01 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: getter-disp
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 63f74d54801461025c57
  says: the dispatcher sends trustedSigner() (0xf74d5480) to 0x025c
  for:
  - evidence-1
- id: getter-slot
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b6004546101f9906001600160a01b03168156
  says: trustedSigner() returns the address in storage slot 4
  for:
  - evidence-1
  - what
- id: set-disp
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 6356a1c7011461014557
  says: the dispatcher sends setTrustedSigner (0x56a1c701) to 0x0145
  for:
  - evidence-2
- id: set-stub
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b610128610153366004610ff4565b61046156
  says: from 0x0145 the argument is decoded and control jumps to the setter body at 0x0461
  for:
  - evidence-2
- id: set-store
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b610469610856565b6001600160a01b0381166104905760405163d92e233d60e01b815260040160405180910390fd5b6004546040516001600160a01b038084169216907f4a297cf5d32586f80d2b0708a39d2da1f46e6ae7722171e1c51dfd685b5b8aa8905f90a3600480546001600160a01b0319166001600160a01b0392909216919091179055
  says: the setter runs the owner check at 0x0856, rejects the zero address, emits an event and writes the new signer
    to slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0x9528659d4ff876a16e36c692ed34a71c03a9cc3f'
  has: 5b5f546001600160a01b031633146103c257
  says: the check at 0x0856 continues only when the caller is the owner stored in slot 0
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9528659d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Card check said unproven (only selectors backed the ECDSA check). Reader added bytecode checks:
    claim recovers with the precompile, loads the trusted signer from slot 4 and reverts unless equal; setTrustedSigner
    is owner-only. PQ-17 candidate, INFORMATIONAL.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the ecrecover result to equal slot 4 (claim-sig, getter-slot), no ERC-1271; owner-only setTrustedSigner rewrites slot 4 (set-store); live: paused false, tokens held"
  claims: "23c2fa276fe920bf2d685639ec1ece56b19bcd07b2437a990b2734b04be00970"
related: []
---

## What happens

This contract pays a reward token to callers whose claim is signed by one stored trusted signer. It is not paused and holds some of the token. If the signer's account takes real code, claims stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x9528659d4ff876a16e36c692ed34a71c03a9cc3f#code) checks each claim's signature with ECDSA against its trusted signer and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xee820458f4ba22590984d1880fd65d1a94aa8e40) can replace the trusted signer with setTrustedSigner.

## Reviewer notes

### Mechanism

Unverified code, read from a decompile and the bytecode. claim(uint256,uint256,uint256,bytes) takes a reentrancy guard, requires not paused, a non-zero amount, block.timestamp <= the signed deadline and the caller's nonce, builds an EIP-712 digest (0x05da), recovers it through 0x099c and 0x0c71 (65-byte signatures) to 0x0e6e, whose STATICCALL to precompile 0x01 forwards GAS (0x0ee8), and at 0x0621 requires the result to equal slot 4, the slot trustedSigner() returns (0x025c), else reverts 0x8baa579f. It then raises the nonce and totalClaimed and transfers the reward token (constant in the code) to the caller. setTrustedSigner (body 0x0461: owner check at 0x0856, non-zero) writes slot 4 at 0x04e9; owner functions check msg.sender, so the owner's own migration does not touch them. State at the block: trustedSigner is 0x0e4e66165cdab0b0083cf5dfc413c246ddb0b2de (an account with no code), paused is false, the contract holds 347,560,490,843,000 base units of the reward token, so the signed path is live; the nonce and deadline are per claim, with no cap or phase.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the bytecode, so a signer with code is never asked.
- Ruled out: A fixed gas amount for the recovery: the only STATICCALL (byte 3817) takes its gas from GAS.
- Ruled out: A proxy or another copy: not a proxy, and no other address runs this code.
- Ruled out: The replay of 0x97da8df162f5e8e69c55771461c95281bf1a695825673fd9be48f2b45c9e488e with code at the signer reverts, but that transaction is not in the published replay record, so it is not cited.
- Ruled out: The same replay fails out of gas under EIP-8151 alone: that is the separate sender-gas-limits row on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
