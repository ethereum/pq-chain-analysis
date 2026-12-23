---
id: wedreamescrow-d9f6d49a-rotate-signer-before-migrating
format: 2
title: 'WedreamEscrow: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  name: WedreamEscrow
  code: verified
  code_url: https://etherscan.io/address/0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee#code
  copies: 1
  admin: '0xfe273bb82fa575fb76be80a3b38ca650a81acd86'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with adminChangeEscrowWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  file: contracts/BidValidator.sol
  line: 33
  has: address signer = ECDSA.recover(digest, signature);
  says: validateBid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  file: contracts/BidValidator.sol
  line: 36
  has: signer == ESCROW_WALLET,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  file: contracts/WedreamEscrow.sol
  line: 274
  has: function adminChangeEscrowWallet
  says: adminChangeEscrowWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee'
  fn: ESCROW_WALLET()(address)
  is: '0x901e0fdaf9326a7b962793d2518ab4cc6e4fef04'
  says: The signer it keeps in storage is 0x901e0fdaf9326a7b962793d2518ab4cc6e4fef04 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x901e0fdaf9326a7b962793d2518ab4cc6e4fef04'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: BidValidator.sol:33-36 compares an ECDSA recovery with the stored ESCROW_WALLET (0x901e\u2026ef04, no code); onlyOwner adminChangeEscrowWallet (line 274) can replace it; owner is a live EOA."
  claims: "96f30c19d6879e7ec346fb6bb2739c7e5a6e9d2e8e56ce5feb27f99c3dcb3cfc"
related: []
---

## What happens

WedreamEscrow checks an ECDSA signature in validateBid and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. adminChangeEscrowWallet changes the signer.

## Evidence

- [validateBid](https://etherscan.io/address/0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [adminChangeEscrowWallet](https://etherscan.io/address/0xd9f6d49a72e9e36ece53c8d2087c1a0773c388ee#code) changes the signer; only the owner can call it.
- The signer at the block is [0x901e…ef04](https://etherscan.io/address/0x901e0fdaf9326a7b962793d2518ab4cc6e4fef04), an account without code.

## Reviewer notes

### Mechanism

validateBid (contracts/BidValidator.sol, line 27) recovers a signer on line 33 and tests it on line 36 against the signer it keeps in storage (ESCROW_WALLET() returns 0x901e0fdaf9326a7b962793d2518ab4cc6e4fef04). Neither isValidSignature selector is in the code, so that account is never asked. adminChangeEscrowWallet (contracts/WedreamEscrow.sol, line 274) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
