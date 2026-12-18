---
id: tandemriders-13f196f4-rotate-signer-before-migrating
format: 2
title: TandemRiders voucher signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace the voucher signer; if that key moves to real code first, every mint is refused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  name: TandemRiders
  code: verified
  code_url: https://etherscan.io/address/0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf34ccbd908ff69bada7ad2c93964c5b74d639d40'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the voucher signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  is: contract
  bytes: 11471
  says: 'the address runs its own 11,471 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: signer-storage
  source: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  file: src/TandemRiders.sol
  line: 99
  has: address public signer;
  says: the trusted signer is kept in storage
  for:
  - what
- id: mint
  source: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  file: src/TandemRiders.sol
  line: 154
  has: function mint(uint8 tier, uint256 price, uint256 nonce, uint256 deadline, bytes calldata signature)
  says: mint is the signed path
  for:
  - evidence-1
  - what
- id: recover
  source: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  file: src/TandemRiders.sol
  line: 167
  has: if (ECDSA.recover(digest, signature) != signer) revert BadSignature();
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - what
- id: compare
  source: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  file: src/TandemRiders.sol
  line: 167
  has: '!= signer'
  says: the comparison target is the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  file: src/TandemRiders.sol
  line: 262
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  fn: owner()(address)
  is: '0xf34cCBD908ff69baDA7AD2C93964C5b74d639D40'
  says: the owner that can replace the signer is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce'
  fn: signer()(address)
  is: '0x049edD8F61a1A4B081dD322E5fb1Ee3480A3c235'
  says: the signer set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13f196f4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TandemRiders mints a rider only on a voucher signed by the signer it stores (src/TandemRiders.sol
    line 99): mint (line 154) requires ECDSA.recover(digest, signature) to equal that address (line 167), and setSigner
    (line 262, onlyOwner) replaces it. PQ-17, INFORMATIONAL (the row was LOW): a migration notice; a signer whose
    account takes real code cannot authorise a mint until it is replaced, and the owner 0xf34cCBD908ff69baDA7AD2C93964C5b74d639D40
    is a live account. The refuter agreed after testing the stored signer (0x049edD8F61a1A4B081dD322E5fb1Ee3480A3c235,
    no code), the owner, the same-call comparison, and a real mint at block 26,047,382; its checks stand on the
    card.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the voucher with ECDSA and requires the stored signer (TandemRiders.sol:167); setSigner is onlyOwner and the owner is a live account, so the key can be rotated."
  claims: "35cc8b22024e0e8fbd327303e3f1e8eaec71f8a9b88f9a4b145a268a428ba3a3"
related: []
---

## What happens

TandemRiders mints a rider only on a voucher signed by the signer it stores. It recovers the voucher signer with ECDSA and requires it to equal that stored address; the owner can replace it. A signer whose account takes real code can no longer authorise a mint until it is replaced.

## Evidence

- [mint](https://etherscan.io/address/0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce#code) recovers the voucher signature and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x13f196f4c3b4496977c5f68bc4ca3e0c6103ccce#code) replaces the stored signer, and the owner at the block is a live account.

## Reviewer notes

### Mechanism

signer is stored at src/TandemRiders.sol line 99. mint (line 154) builds the voucher digest and requires ECDSA.recover(digest, signature) to equal the stored signer (line 167). setSigner (lines 262-266, onlyOwner) replaces it. The owner at the block is 0xf34cCBD908ff69baDA7AD2C93964C5b74d639D40 and the stored signer is 0x049edD8F61a1A4B081dD322E5fb1Ee3480A3c235.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is compared with the stored signer and the signer account is never asked.
- Ruled out: A signer no function replaces: setSigner replaces it, and the owner is a live account.
- Ruled out: A path closed for good: closeMint (line 192) can end minting, but it has not been called at the block and the owner can still replace the signer, so the notice stands.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
