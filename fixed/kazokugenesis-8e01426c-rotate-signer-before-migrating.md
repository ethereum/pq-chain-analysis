---
id: kazokugenesis-8e01426c-rotate-signer-before-migrating
format: 2
title: Kazoku Genesis mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer account moves to real code; the owner can replace either signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  name: KazokuGenesis
  code: verified
  code_url: https://etherscan.io/address/0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cd1d630188e8af192024eedfa11d4c16fb486ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with setPrivateSigner or setOriginSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  file: contracts/KazokuGenesis.sol
  lines:
  - 117
  - 125
  has: .recover(_signature)
  says: isWhiteList recovers the signer with ECDSA and compares it with the target key
  for:
  - evidence-1
  - justification
  - what
- id: private
  source: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  file: contracts/KazokuGenesis.sol
  lines:
  - 169
  - 184
  has: isWhiteList(_privateSignature, privateSigner) == 1
  says: mint_private mints only with a signature of privateSigner or originSigner
  for:
  - evidence-1
  - what
- id: public
  source: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  file: contracts/KazokuGenesis.sol
  lines:
  - 155
  - 161
  has: 'require(balanceOf(_msgSender()) + _quantity <= cap_public, "Error: You can''t mint more.");'
  says: in mint_public a signature only raises the cap; without one the buyer mints up to cap_public
  for:
  - what
- id: setters
  source: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  file: contracts/KazokuGenesis.sol
  lines:
  - 67
  - 78
  has: function setOriginSigner(address _value)
  says: the owner can replace privateSigner and originSigner
  for:
  - action
  - evidence-2
  - justification
- id: setlock
  source: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  file: contracts/KazokuGenesis.sol
  lines:
  - 41
  - 44
  has: function setLock(locked _value)
  says: the owner can open or close the sale
  for:
  - what
- id: lock
  call: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  fn: lockState()(uint8)
  is: '0'
  says: the sale is CLOSED at the block
  for:
  - what
- id: owner
  call: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  fn: owner()(address)
  is: '0x5cd1d630188e8af192024eedfa11d4c16fb486ba'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x5cd1d630188e8af192024eedfa11d4c16fb486ba'
  is: 9
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: sig-private
  call: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  fn: privateSigner()(address)
  is: '0x2ba0e438ff7bcda2c8767c0bfb75bc9b2390728b'
  says: the stored private signer
  for:
  - what
- id: sig-origin
  call: '0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b'
  fn: originSigner()(address)
  is: '0x4a97b0dc6e759a61101683f106f90271ea79a56d'
  says: the stored origin signer
  for:
  - what
- id: code-private
  code: '0x2ba0e438ff7bcda2c8767c0bfb75bc9b2390728b'
  is: empty
  says: the private signer has no code at the block
  for:
  - notes
- id: code-origin
  code: '0x4a97b0dc6e759a61101683f106f90271ea79a56d'
  is: empty
  says: the origin signer has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8e01426c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: KazokuGenesis private mint and the public mint''s higher cap accept only
    ECDSA signatures from the two stored signer keys (no ERC-1271); the owner, a live account with no code, can
    replace either key and can reopen the closed sale. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhiteList (KazokuGenesis.sol:117-125) compares an ECDSA recovery with privateSigner/originSigner; owner setters at 67-78; lockState 0 with setLock to reopen, all read at the block"
  claims: "2ded58a67df1a3588614ff2e08b0d3486c24575a3266420d0d36d344e6b05445"
related: []
---

## What happens

This NFT sale's private mint needs a signature from one of two stored signer keys; in the public mint it raises the buyer's cap. The sale is closed at the block; the owner can reopen it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isWhiteList](https://etherscan.io/address/0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b#code) recovers the signer with ECDSA and compares it with the stored privateSigner or originSigner.
- [setPrivateSigner and setOriginSigner](https://etherscan.io/address/0x8e01426c2eadd6b31d538590bcec2b0ea6f40b4b#code) let the owner replace either key.

## Reviewer notes

### Mechanism

isWhiteList (lines 117-125) hashes msg.sender as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA 4.5 (ecrecover, revert on a zero result) and compares it with the stored target key. mint_private (lines 169-184) mints only when the signature recovers privateSigner or originSigner, else reverts. mint_public (lines 150-164) uses the same checks only to raise the per-wallet cap; without them a buyer still mints up to cap_public. lockState is CLOSED (0) at the block, so both mints revert today; the owner (an EOA with nonce 9) can reopen with setLock (lines 41-44) and replace either signer with setPrivateSigner or setOriginSigner (lines 67-78). Both signer addresses hold no code at the block. 12 of 500 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isWhiteList uses only ECDSA recover (lines 117-125).
- Ruled out: a fixed gas amount: recovery uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a closed path: the sale is CLOSED at the block, but the owner is a live EOA and setLock reopens it.
- Ruled out: a direct path replacing the private mint: mint_private reverts without a signature; only the public mint works without one, at the lower cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
