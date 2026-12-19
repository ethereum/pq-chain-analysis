---
id: contract-e9a3dd41-fixed-signer
format: 2
title: NFT redemption stops if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the redemption signer moves its account to real code; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  code: bytecode
  code_url: https://etherscan.io/address/0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee53deae33fcd94163c0a82ecd0fe2ec7d07846b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the redemption signer's account free of real code, or deploy a new contract with a new signer first.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  has: 7f000000000000000000000000ee53deae33fcd94163c0a82ecd0fe2ec7d07846b6001600160a01b0316816001600160a01b0316146112fa57
  says: the recovered address is compared with the constant signer and the call reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  has: 5afa
  says: the precompile call forwards all remaining gas
  for:
  - what
- id: fixed
  selector: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: setRedemptionSigner(address)
  absent: true
  says: no setter for the redemption signer
  for:
  - action
  - justification
- id: redeem
  selector: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: redeem(uint256,uint256,uint256,bytes32,uint256,bytes)
  says: the signed redeem function exists
  for:
  - what
- id: signer
  call: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: redemptionSigner()(address)
  is: '0xee53deae33fcd94163c0a82ecd0fe2ec7d07846b'
  says: the redemption signer
  for:
  - justification
  - what
- id: eoa
  code: '0xee53deae33fcd94163c0a82ecd0fe2ec7d07846b'
  is: empty
  says: the signer has no code today
  for:
  - action
- id: owner
  call: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: owner()(address)
  is: '0xee53deae33fcd94163c0a82ecd0fe2ec7d07846b'
  says: the owner is the same key
  for:
  - what
- id: paused
  call: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: paused()(bool)
  is: 'true'
  says: the contract is paused
  for:
  - what
- id: unpause
  selector: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: unpause()
  says: an unpause function exists
  for:
  - what
- id: name
  call: '0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe'
  fn: name()(string)
  is: Gentea NFT Equipment Mainnet Smoke TEST
  says: the contract names itself a test
  for:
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
- who: r-e9a3dd41, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ''Smoke TEST'' contract: redeem accepts only the signer constant in the code (0xee53...846b,
    also the owner), recovered with all gas, no setter. It is paused, and the pause blocks redeem; the owner can
    unpause, which reopens it. Re-rated from MEDIUM to INFORMATIONAL PQ-17; 2 tokens, 0 ETH. Stays a candidate with
    its question (what a redemption gives). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result with the PUSH32 signer 0xee53...846b and otherwise reverts with 0xe56e9f8f; no setter, no ERC-1271; all checks pass on the node"
  claims: "b7bcca90389b3d211f489f1a12a83cbec509269d761857702c386f1494931eb7"
related: []
---

## What happens

This test NFT contract accepts redeem only with an ECDSA signature from one signer address written into its code. If that account takes real code, redeem stops working; an EIP-7702 delegation keeps working. It is paused, and its owner, the same key, can unpause it.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe9a3dd41e187c4639a68328032770ac4ddd7d9fe#code) compares the recovered address with the constant signer and reverts otherwise.

## Reviewer notes

### Mechanism

redeem(uint256,uint256,uint256,bytes32,uint256,bytes) (0xd80ee028) hashes an EIP-712 message and calls the ecrecover precompile with all remaining gas (GAS; STATICCALL at 0x21c2). At 0x1277 the recovered address is compared (EQ) with the immutable 0xee53deae...846b pushed as a PUSH32 constant; on mismatch it reverts with error 0xe56e9f8f. redemptionSigner() returns the same constant. No setter for it exists among the selectors and the contract is not a proxy. The same EOA is owner and treasury. At the block the contract is paused, 2 tokens minted, holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call passes GAS, all remaining gas.
- Ruled out: ERC-1271: no isValidSignature call appears; the only branch on the recovered address is the EQ with the constant.
- Ruled out: key-state: the signer has no code at the block and has sent 7 transactions.
- Ruled out: path-closed: paused, but the live owner can call unpause (0x3f4ba83a).

### Questions

- Whether redeem is gated by the pause, and what a redemption grants a holder, are not read from the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
