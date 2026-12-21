---
id: contract-b35fb92f-signed-shortcut-lost
format: 2
title: Contract's signatures stop if a signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; each signer can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  code: bytecode
  code_url: https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code
  copies: 3
  family: 98b58a32ca9426847fea66db87c1f145
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Act through direct calls from the signer accounts instead of signatures before moving any of them to real
  code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 isValidSignature
  for:
  - what
- id: rec
  bytecode: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  has: 60015afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - evidence-1
  - what
- id: k1
  bytecode: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  has: 7f0000000000000000000000001377c01c263d431891ae405cc964c6ae6c2e8e66168114
  says: the recovered address is compared with constant 0x1377c01c
  for:
  - evidence-1
  - justification
  - what
- id: k2
  bytecode: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  has: 7f000000000000000000000000d0756e9e2ec1310e3b8e68b5b827fca91a82a07281168214
  says: else with constant 0xd0756e9e
  for:
  - evidence-1
  - justification
  - what
- id: k3
  bytecode: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  has: 7f00000000000000000000000022c6e59c90a58ad9d718ede3593ef3e86165f7821614
  says: else with constant 0x22c6e59c
  for:
  - evidence-1
  - justification
  - what
- id: noproxy
  code: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  is: contract
  bytes: 11632
  says: the address runs its own code of 11,632 bytes, not a proxy
  for:
  - notes
- id: s1
  code: '0x1377c01c263d431891ae405cc964c6ae6c2e8e66'
  is: empty
  says: signer 0x1377c01c has no code
  for:
  - notes
- id: s2
  code: '0xd0756e9e2ec1310e3b8e68b5b827fca91a82a072'
  is: empty
  says: signer 0xd0756e9e has no code
  for:
  - notes
- id: s3
  code: '0x22c6e59c90a58ad9d718ede3593ef3e86165f782'
  is: empty
  says: signer 0x22c6e59c has no code
  for:
  - notes
- id: direct-fn
  selector: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has a direct arbitraryCalls entry point
  for:
  - action
  - justification
  - what
- id: caller-gate
  bytecode: '0xb35fb92f816741af71955ab7ab633171c1f4dfdc'
  has: 337f000000000000000000000000d0756e9e2ec1310e3b8e68b5b827fca91a82a072
  says: msg.sender is compared with the signer constant 0xd0756e9e
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b35fb92f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19, not PQ-17: the same signers keep a direct, CALLER-gated arbitraryCalls(address[],bytes[])
    (0x1f3177ba), plus transfer and approve; the action should say the direct call remains (the card was edited
    after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract: isValidSignature recovers with all gas and accepts three signer constants (0x1377c01c,
    0xd0756e9e, 0x22c6e59c; plain); no setter or proxy. The same signers call it directly (arbitraryCalls 0x1f3177ba
    and others, gated on CALLER), so a migrated signer loses only the signed path: moved from signer-upgrade-only
    MEDIUM to signed-shortcut-lost, INFORMATIONAL PQ-19. The refuter''s objection (the author had PQ-17 and a redeploy
    action) is corrected. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers via precompile 0x01 against three PUSH32 signers with no setter; each signer is also compared with CALLER (AND CALLER EQ) at many sites, so direct calls remain"
  claims: "ad3f378f55bab73d3a7af54158b32538c0e194f77d616804bca2717f96f031f1"
related: []
---

## What happens

This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it from one of three addresses written into its code. A signer whose account takes real code stops counting, and can still act by calling the contract directly; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code) recovers the signer with all gas and compares it with three constant addresses.

## Reviewer notes

### Mechanism

Unverified code. isValidSignature (0x1626ba7e) recovers the signer via STATICCALL to precompile 0x01 with all remaining gas (offset 0x1a89), then compares the result with constant 0x1377c01c… (0x196c), else 0xd0756e9e… (0x1a23), else 0x22c6e59c… (0x19f7), and returns the magic value on a match. The signers are PUSH32 immediates: no storage, no setter. The address is no proxy (no DELEGATECALL, empty proxy slots). The three signers are accounts without code with nonces above 62,000 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: the recovery is PUSH1 1, GAS, STATICCALL, so it forwards all gas.
- Ruled out: a setter or upgrade: the signers are code constants; the code has no DELEGATECALL and no proxy slot.
- Ruled out: key-state: all three signers are live accounts without code at the block.
- Ruled out: old note named one signer; the code accepts three.

### Questions

- Who holds the three signer keys, and who relies on this contract's ERC-1271 answers? Nobody called it in the 90 days to the block and it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
