---
id: contract-7a56a078-signer-upgrade-only
format: 2
title: Ticket claims stop if the claim signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the ticket mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a56a078da312bbfb5916ce118786f39cf6df74f#code
  proxy_of: '0xea9d4ea105fa433862c4713b6785cefdb6919229'
  copies: 2
  family: 6d7fa54613d48f8e34c7b3295055ecaf
  upgradeable: 'yes'
  admin: '0x61e458356c8170688de7b1ea229afc6ee7ba52b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
unfixed: third-party
action: Keep the claim signer key off real code, or upgrade the contract to trust a new signer before that account
  moves.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xea9d4ea105fa433862c4713b6785cefdb6919229'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xea9d4ea105fa433862c4713b6785cefdb6919229'
  has: 5b6001600160a01b0316146118fc5760405162461bcd60e51b815260206004820152600f60248201526e77726f6e67207369676e6174757265
  says: the recovered address is compared for equality with the stored signer, and a mismatch reverts with 'wrong
    signature'
  for:
  - evidence-1
  - justification
  - what
- id: adminset
  bytecode: '0xea9d4ea105fa433862c4713b6785cefdb6919229'
  has: 61019d80546001600160a01b031916734992a2cbdc671d297fe2e1dd953ab6417110984117
  says: the code writes the signer slot 0x19d only with the constant 0x4992a2cb...9841
  for:
  - action
  - justification
  - what
- id: admin
  storage: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  slot: '0x19d'
  is: '0x0000000000000000000000004992a2cbdc671d297fe2e1dd953ab64171109841'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: init
  call: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  fn: initialize()()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: setup cannot run again
  for:
  - what
- id: upgrade
  call: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  fn: upgradeTo(address)()
  args:
  - '0xea9d4ea105fa433862c4713b6785cefdb6919229'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can upgrade the code
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  fn: owner()(address)
  is: '0x61e458356c8170688de7b1ea229afc6ee7ba52b0'
  says: the owner who can upgrade
  for:
  - action
  - what
- id: ownerlive
  nonce: '0x61e458356c8170688de7b1ea229afc6ee7ba52b0'
  is: 102
  says: the owner key has sent transactions
  for:
  - what
- id: signer
  code: '0x4992a2cbdc671d297fe2e1dd953ab64171109841'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: paused
  call: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - what
- id: claimtx
  tx: '0xff1bb43398d0bb5ca8b45b0c930144064d4d3b1d3b53cd9d0b1555e3770be8c9'
  to: '0x7a56a078da312bbfb5916ce118786f39cf6df74f'
  ok: true
  says: a call of the signed claim (0x9e852f75) to this address succeeded
  for:
  - evidence-2
  - what
- id: "who-sends"
  tx: "0x4f961bc00db8ea1c07d04be81244be8e9fd0c733820efb480027d819578396ae"
  to: "0x7a56a078da312bbfb5916ce118786f39cf6df74f"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-7a56a078, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to signer-upgrade-only (PQ-17): the ticket claim compares ecrecover
    with the stored admin key (slot 0x19d), written only by initialize; only the live owner''s upgrade replaces
    it. Live: not paused, no cap or deadline. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode ticket claim compares ecrecover with stored admin key written only by initialize; owner upgrade replaces it; live: not paused"
  claims: "7757a5da1674f78b9568681cb3590bfd4990e98b3fef5d0ecf168c1b58c15184"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ticket claim mints on a stored signer set once at setup; only the owner's upgrade replaces it; claims not paused; claimant loses only a mint"
  claims: "d67755c9e58fdddd3092b458819c55b8876abe25a65d5e575c91b3e159c9959e"
related: []
---

## What happens

This ticket NFT mints a claimed ticket with a signature that recovers to one stored signer address, else it reverts. Claims are not paused. The signer is set once at setup; only an upgrade by the owner replaces it. If that account takes real code, claims fail. Claimants cannot make it vouch.

## Evidence

- The [code](https://etherscan.io/address/0xea9d4ea105fa433862c4713b6785cefdb6919229#code) recovers the signer with ecrecover and reverts with "wrong signature" unless it equals the stored signer.
- A [signed claim](https://etherscan.io/tx/0xff1bb43398d0bb5ca8b45b0c930144064d4d3b1d3b53cd9d0b1555e3770be8c9) succeeded through this address.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of unverified code at 0xea9d4ea1. Function 0x9e852f75(uint256 code, bytes signature) requires the contract not paused, a 65-byte signature, recovers it with a staticcall to the precompile at address 1 with all remaining gas, loads storage slot 0x19d (the admin() getter) and reverts with "wrong signature" unless they match; it then marks the code claimed and mints the next token to the caller. The only write to slot 0x19d in the code stores the constant 0x4992a2cb...9841, reached from initialize(), which reverts at the block as already initialized. No setter for the signer exists among the selectors. upgradeTo and upgradeToAndCall are gated by onlyOwner; the owner 0x61e45835 is an account without code that has sent 102 transactions. The signer 0x4992a2cb has no code and nonce 5 at the block. Amended text: claimants need the key's signature and lose the ticket mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old note said the signer is the owner: the compared value is slot 0x19d (admin()), 0x4992a2cb, not owner() 0x61e45835; transferOwnership does not change it.
- Ruled out: a setter that replaces the signer: the only write to slot 0x19d stores a constant from initialize, which is already done; so the root issue is upgrade-only, not rotation by a function.
- Ruled out: an ERC-1271 path or code-size branch for the signer: the comparison is a plain equality after ecrecover; the only other staticcalls are ownerOf (0x6352211e) calls to other contracts.
- Ruled out: fixed gas: the precompile call forwards GAS, so the higher price breaks nothing by itself.
- Ruled out: unused implementation: this address is the proxy in use (initialized, 21 transactions in 90 days per the dossier); the implementation 0xea9d4ea1 is the second member of the family of two and is not a separate user-facing deployment.
- Ruled out: a direct path: publicMint is a paid mint capped by maxSupply, not the free claim of a code; I did not establish whether it is open at the block (totalSupply 1212 is above maxSupply 1120).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
