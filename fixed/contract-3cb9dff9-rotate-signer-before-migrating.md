---
id: contract-3cb9dff9-rotate-signer-before-migrating
format: 2
title: Payout authorizer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the authorizer's account takes real code; the owner can set a new authorizer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  code: bytecode
  code_url: https://etherscan.io/address/0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setAuthorizer with a new key before the authorizer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 5b6001600160a01b031614610866576040516317
  says: the recovered address must equal the value loaded from slot 1, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: digest
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 8b338c8c8c8c8c61051f565b60015460408051
  says: the signed digest includes the caller, and slot 1 (the authorizer) is loaded for the comparison
  for:
  - what
- id: payeth
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 339083908381818185875af1
  says: ETH is sent to the caller
  for:
  - what
- id: paytok
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 3383610b09
  says: tokens are transferred to the caller
  for:
  - what
- id: no1271
  selector: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter
  selector: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  fn: setAuthorizer(address)
  says: a function to replace the authorizer exists
  for:
  - action
  - justification
- id: sstore1
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 5b61036f610ac2565b6001600160a01b038116610396576040516310b1cc1760e31b815260040160405180910390fd5b600180546001600160a01b
  says: setAuthorizer runs the owner check, rejects the zero address and writes slot 1
  for:
  - action
- id: onlyowner
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 5b5f546001600160a01b031633146104fc
  says: the owner check compares slot 0 with the caller
  for:
  - action
  - justification
  - whose
- id: wtok
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 5b6102a8610ac2565b
  says: withdrawToken starts with the owner check
  for:
  - whose
- id: wnat
  bytecode: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  has: 5b6103ef610ac2565b
  says: withdrawNative starts with the owner check
  for:
  - whose
- id: auth
  call: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  fn: authorizer()(address)
  is: '0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777'
  says: the authorizer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  fn: owner()(address)
  is: '0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777'
  says: the owner at the block is the same account
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: eoa
  code: '0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777'
  is: empty
  says: the authorizer and owner has no code
  for:
  - evidence-2
- id: paused
  call: '0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cb9dff9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: pays tokens or ETH on a claim the stored authorizer (slot 1) signed
    with ECDSA, no ERC-1271; the owner (same account, no code, nonce 0, presumed live) replaces it with setAuthorizer.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at block 26438999: claim 0xc892a14a recovers via precompile 1 and requires slot 1 (authorizer); onlyOwner setAuthorizer writes slot 1; owner=authorizer EOA, not paused, no ERC-1271."
  claims: "22c70eb6ab2df0e75444649f79eaefbefe360ac389b9f86ff426a28cff4379e9"
related: []
---

## What happens

This unverified contract pays tokens or ETH to a caller who presents a claim signed with ECDSA by one stored authorizer key. If that authorizer's account takes real code, claims fail; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297#code) recovers the claim signer and requires it to equal the stored authorizer.
- [authorizer()](https://etherscan.io/address/0x3cb9dff95ba8b2720a2746f8fa1fcc3d3e043297#readContract) and owner() both return 0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777, an account without code.

## Reviewer notes

### Mechanism

Selector 0xc892a14a (bytes16 id, address[] tokens, uint256[] amounts, uint64 deadline, bytes sig) runs whenNotPaused and nonReentrant, rejects ETH, a used id, a passed deadline, unsorted tokens and zero amounts, builds an EIP-712 digest that includes msg.sender (0x7e4), recovers it with OpenZeppelin 5 ECDSA (s bound, staticcall to precompile 1 with all gas, 0xeab), and requires the result to equal storage slot 1, the authorizer (0x7ef, 0x83f; revert otherwise). It then marks the id used and sends each amount to msg.sender: ETH by call (0x8f9) or tokens by SafeERC20 transfer (0x964). setAuthorizer (0x058a628f, body at 0x367) is onlyOwner (0xac2 compares slot 0 with CALLER), rejects the zero address and stores the new key in slot 1 (0x3b5). withdrawToken and withdrawNative are onlyOwner too (0x2a0, 0x3e7). At the block owner and authorizer are the same account, 0xb71ceb4c954fd2c2472a4ee5716286c9d8eb7777, which has no code and nonce 0; a key that never sent a transaction is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: the ERC-1271 selector 0x1626ba7e is absent, and the recovered address is compared directly with slot 1.
- Ruled out: a rated finding: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; no replay is listed for this code.
- Ruled out: a signature relied on later: the authorizer is also the owner, which can void outstanding claims at any time by setAuthorizer or by withdrawing the funds, so migrating adds nothing beyond a notice.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, holds its own state (owner, authorizer) and ETH; its one transaction in 90 days (0x2f72e9a7…) went to another contract, with selector 0xe3ead59e, which this code does not have.
- Ruled out: the decompiled reading: none was used; the judgment rests on a disassembly of the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
