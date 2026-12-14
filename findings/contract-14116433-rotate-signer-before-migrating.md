---
id: contract-14116433-rotate-signer-before-migrating
format: 2
title: Signed ETH claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x141164335d78c924e3b9656a66b74cee28af289f'
  code: bytecode
  code_url: https://etherscan.io/address/0x141164335d78c924e3b9656a66b74cee28af289f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with updateSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x141164335d78c924e3b9656a66b74cee28af289f'
  has: 63c436fe211461021e57
  says: selector 0xc436fe21 (the claim) is dispatched to 0x021e
  for:
  - what
- id: pause-guard
  bytecode: '0x141164335d78c924e3b9656a66b74cee28af289f'
  has: 60035460ff161561064c57
  says: the claim at 0x0629 reverts unless the pause flag in slot 3 is clear
  for:
  - what
- id: paused
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0x604c5ab7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'claim_paused() is false: claims are not paused'
  for:
  - what
- id: ecdsa-load
  bytecode: '0x141164335d78c924e3b9656a66b74cee28af289f'
  has: 6001549091506106fa906001600160a01b03168286
  says: after the payout routine, the claim loads the signer from slot 1 and calls the check at 0x0eb4
  for:
  - justification
  - what
- id: recover
  bytecode: '0x141164335d78c924e3b9656a66b74cee28af289f'
  has: 6020604051602081039080840390855afa15
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0x141164335d78c924e3b9656a66b74cee28af289f'
  has: 846001600160a01b0316610ed68285610f97565b6001600160a01b03161495
  says: the recovered address is compared for equality with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x141164335d78c924e3b9656a66b74cee28af289f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-2
  - what
- id: no1271-legacy
  selector: '0x141164335d78c924e3b9656a66b74cee28af289f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - evidence-2
- id: signer
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  fn: signer()(address)
  is: '0x212548dc534a3320580dfd16275066e47be7b5c7'
  says: the stored claim signer is 0x2125...b5c7
  for:
  - what
- id: signer-2023
  storage: '0x141164335d78c924e3b9656a66b74cee28af289f'
  slot: 1
  is: '0x212548dc534a3320580dfd16275066e47be7b5c7'
  at: 16533261
  says: the same signer was stored when the cited claim was paid
  for:
  - evidence-1
- id: signer-code
  code: '0x212548dc534a3320580dfd16275066e47be7b5c7'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: owner
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  fn: owner()(address)
  is: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
  says: the owner is 0x5e16...b14c
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
  min: 238
  says: the owner is an account that has sent transactions
  for:
  - action
- id: setter-owner
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
  is: 0x
  says: updateSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not owner
  says: updateSigner is refused to anyone but the owner
  for:
  - action
  - evidence-2
- id: pause-setter
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  fn: updateClaimPaused(bool)()
  args:
  - true
  from: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
  is: 0x
  says: the owner can pause claims
  for:
  - what
- id: sweep-owner
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0x7c4a285e000000000000000000000000000000000000000000000000008d79ed55c51c09'
  from: '0x5e16646972d0325ad56e8bce974a4734e43db14c'
  is: 0x
  says: the owner can withdraw the whole ETH balance with emergencyTransferEther
  for:
  - what
  - whose
- id: sweep-other
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0x7c4a285e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not owner
  says: emergencyTransferEther is refused to anyone but the owner
  for:
  - whose
- id: live
  call: '0x141164335d78c924e3b9656a66b74cee28af289f'
  data: '0xc436fe2100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000003a43b68e5100000000000000000000000000000000000000000000000000000000000000000041b210dba0d2e5644e05fa64bac362d70ba29031ff1606bae87c59c63e15d1750e5ad14b8e776678fb85d29c0606f448a90a85ea3f029ba2f30c05a03b328dabfb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: invalid signature
  says: 'the cited claim sent by a new caller passes every earlier guard and is refused only by the signature check:
    the path is open'
  for:
  - what
- id: count
  storage: '0x141164335d78c924e3b9656a66b74cee28af289f'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the claim counter is 2
  for:
  - what
- id: count-2023
  storage: '0x141164335d78c924e3b9656a66b74cee28af289f'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  at: 16533261
  says: the counter already stood at 2 after the claim of February 2023
  for:
  - what
- id: count-start
  storage: '0x141164335d78c924e3b9656a66b74cee28af289f'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 16532615
  says: the counter was 0 just before the first claim of February 2023
  for:
  - what
- id: claimtx
  tx: '0xc05069b6d29f031d5dbcabbb0bbc1b1851365c7c1434e5b47913533a98aa3411'
  to: '0x141164335d78c924e3b9656a66b74cee28af289f'
  ok: true
  says: the cited claim succeeded
  for:
  - evidence-1
  - what
- id: bal-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x141164335d78c924e3b9656a66b74cee28af289f'
  is: 56222031969393673
  at: 16533260
  says: the balance before the cited claim's block
  for:
  - evidence-1
  - what
- id: bal-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x141164335d78c924e3b9656a66b74cee28af289f'
  is: 39822031969393673
  at: 16533261
  says: the balance after the cited claim's block, which fell by the claim's amount
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14116433, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; claim path live, the owner can updateSigner,
    pause or withdraw.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored signer in slot 1 checked by ecrecover only (cmp, no1271); owner-only updateSigner (setter-owner/other); not paused and a fresh claim fails only on the signature (live)."
  claims: "df192ecaa0f49222b1dbe0540519a6e731b446b571c1ec89f6fe66570948babe"
- who: "reader-41, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim check (cmp, recover, no 1271 selectors), path live (paused false, fresh claim fails only at signature), owner-only updateSigner and sweep pass; 0.0164 ETH matches balances"
  claims: "68188d156fa0228337874d93bd497c6ddc4c7eff6c333b348b7c6e9a2cf3037c"
related: []
---

## What happens

It pays out ETH on a claim signed by one stored signer key, checked with ECDSA only. Claims are open (not paused); only two were made, both in 2023. A signer account with real code fails every claim; an EIP-7702 delegation still works. The owner can set a new signer or withdraw the ETH.

## Evidence

- [A 2023 claim](https://etherscan.io/tx/0xc05069b6d29f031d5dbcabbb0bbc1b1851365c7c1434e5b47913533a98aa3411) paid out 0.0164 ETH after its signature was checked with ECDSA against the stored signer.
- [The bytecode](https://etherscan.io/address/0x141164335d78c924e3b9656a66b74cee28af289f#code) has no ERC-1271 path; the owner replaces the signer with updateSigner.

## Reviewer notes

### Mechanism

Selector 0xc436fe21 (the claim) runs at 0x0629: it reverts 'claim paused' when the flag in slot 3 is set, checks the array lengths, then calls 0x0a3e with the caller and the arrays. That routine marks the claim used (it reverts 'project claimed' on a repeat), pays the caller in ETH through 0x08bf or in a token through 0x0951, and builds the signed hash. Back at 0x06e0 the signer in slot 1 is loaded and 0x0eb4 recovers the signature through the ecrecover precompile (a staticcall to address 1 with all remaining gas) and compares the result with that signer; a mismatch reverts 'invalid signature' and undoes the payment. It then logs the claim and increments the counter in slot 2. updateSigner (0xa7ecd37e), updateClaimPaused (0xf343f6bf), emergencyTransferEther (0x7c4a285e, to the owner) and emergencyTransferToken (0xad9301a7, to the owner) require the owner in slot 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and the only staticcall is the recovery.
- Ruled out: a closed path: claims are not paused, and a fresh claim from a new caller reaches the signature check and fails only there ('invalid signature').
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a rated issue: no other party holds a signature that the contract re-checks later; a claim signature is used once, at the claim.

### Questions

- Who holds the signer key 0x2125...b5c7? It has never sent a transaction; the action is addressed to the owner, who can replace it.
- Explorer lists show no token ever received; no token balance was read, so the card says nothing of tokens held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
