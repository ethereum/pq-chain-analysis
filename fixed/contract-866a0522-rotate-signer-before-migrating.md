---
id: contract-866a0522-rotate-signer-before-migrating
format: 2
title: Moments bid contract's signing key must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can replace the key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  code: bytecode
  code_url: https://etherscan.io/address/0x866a052241c16c42c4ad6511f823af8fe908bec1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f2b4387ece0312c8372139aebadd6bf14ac3202'
value:
  usd: 1442
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignVerifier (owner only) before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  fn: claimOfferFromSig(bytes,uint256,address,address,uint256,address,address)
  says: the contract has claimOfferFromSig
  for:
  - what
- id: set-fn
  selector: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  fn: setSignVerifier(address)
  says: the contract has setSignVerifier
  for:
  - action
  - what
- id: no-1271
  selector: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector appears nowhere in the code, so no signer is asked through ERC-1271
  for:
  - what
- id: signer-slot
  storage: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  slot: '0x12'
  is: '0x00000000000000000000000080e95aafd337d06b21f64b8748b6fd5c2bd51fad'
  says: storage slot 0x12 holds the signing key 0x80e9...1fad
  for:
  - evidence-1
  - what
- id: claim-cmp
  bytecode: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  has: 601260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610e24828a612983565b73ffffffffffffffffffffffffffffffffffffffff1614610e7a57
  says: claimOfferFromSig loads slot 0x12, recovers a signer and jumps on equality, else reverts
  for:
  - evidence-1
  - justification
  - what
- id: set-owner
  bytecode: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  has: 5b61231c61277d565b73ffffffffffffffffffffffffffffffffffffffff1661233a611afa565b73ffffffffffffffffffffffffffffffffffffffff161461239057
  says: the setter requires the caller to equal the owner read from slot 0
  for:
  - action
  - justification
  - what
- id: owner-is
  call: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  fn: owner()(address)
  args: []
  is: '0x8F2b4387eCe0312c8372139aeBaDD6bF14AC3202'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x80e95aafd337d06b21f64b8748b6fd5c2bd51fad'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: nft-name
  call: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  fn: name()(string)
  args: []
  is: Moments
  says: the contract's NFT collection (slot 0x15) is named Moments
  for:
  - what
- id: bal-16m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: '798830000000000000'
  says: the contract's ETH balance, 0.79883 ETH
  at: 16000000
  for:
  - what
- id: bal-20m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: '798830000000000000'
  says: the contract's ETH balance, 0.79883 ETH
  at: 20000000
  for:
  - notes
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: '798830000000000000'
  says: the contract's ETH balance, 0.79883 ETH
  for:
  - what
- id: refute-idle-bal-18m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: '798830000000000000'
  at: 18000000
  says: the contract holds 0.79883 ETH at block 18,000,000
  for:
  - what
- id: refute-idle-bal-24m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: '798830000000000000'
  at: 24000000
  says: the contract holds 0.79883 ETH at block 24,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-866a0522, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''unchanged since block 16,000,000'' reads as idle but claims move no ETH (they credit
    internal balances), so it shows nothing about use of the signed path; say only what is checked (same balance
    at 16M, 20M, 26.4M) and that the last traced signed claim was block 12,641,194, or drop the idleness implication
    (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Moments bid contract''s signing key must rotate before moving to real code. This Moments bid contract
    runs claimOfferFromSig only on a plain-ECDSA signature by its stored signing key. That path stops if the key''s
    account takes real code; an EIP-7702 delegation keeps working. The owner can set a new key. It holds 0.79883
    ETH, the same at blocks 16M, 18M, 24M and now. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimOfferFromSig requires ecrecover to equal slot 0x12's key, no ERC-1271 branch, and the owner-only setSignVerifier can replace it, all matching the checks."
  claims: "7a97e8b552a5133f202c18942ba35161c681aa81ba83c475ccaae8d6a3d145c3"
related: []
---

## What happens

This Moments bid contract runs claimOfferFromSig only on a plain-ECDSA signature by its stored signing key. That path stops if the key's account takes real code; an EIP-7702 delegation keeps working. The owner can set a new key. It holds 0.79883 ETH, the same at blocks 16M, 18M, 24M and now.

## Evidence

- [Bytecode](https://etherscan.io/address/0x866a052241c16c42c4ad6511f823af8fe908bec1#code) compares the recovered signer with the key in storage slot 0x12 and reverts if they differ.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. claimOfferFromSig (0x47298e79) hashes its arguments, applies the Ethereum signed-message prefix, recovers the signer with OpenZeppelin-3.x-style ECDSA (v 27/28, zero address reverts; ecrecover called with all gas forwarded) and requires it to equal the address in storage slot 0x12 (pc 0xde2-0xe7a). Only that function reads slot 0x12; setSignVerifier (0xe8649f58, pc 0x2314) writes it behind an owner check (caller == slot 0 owner, an EOA). There is no ERC-1271 branch: the 0x1626ba7e and 0x20c13b0b selectors are absent. The signer is an EOA with nonce 0 at the block (it has never sent a transaction); the owner sent the 2021 claim transaction. The dossier shows no call in the 90 days before the block and 9 recoveries between blocks 12,563,325 and 12,641,194, all of this signer; the ETH balance is the same at blocks 16,000,000 and 20,000,000 and at the block. A direct route, claimOfferFromNFT (0xd5bbc5b4), exists for NFT holders but does not replace the signing key's authority.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all gas (GAS before STATICCALL at pc 0x36e0), so EIP-8151's new price does not break it.
- Ruled out: ERC-1271: no isValidSignature selector in the code, so a signer with real code is never asked.
- Ruled out: withdrawBalanceWithSig (0x85c4184d) recovers a signature and compares it with its own user argument, not the stored key: a separate user-side signed path next to withdrawBalance(); not part of this card.
- Ruled out: no implementation or proxy: the code is its own (no EIP-1967 target), no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
