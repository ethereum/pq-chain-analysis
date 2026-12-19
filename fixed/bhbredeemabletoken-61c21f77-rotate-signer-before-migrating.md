---
id: bhbredeemabletoken-61c21f77-rotate-signer-before-migrating
format: 2
title: BH Token signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Both signed paths work until their signer moves to real code; the owner can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  name: BHBRedeemableToken
  code: verified
  code_url: https://etherscan.io/address/0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Call setMintAuthorizer and setReserveSigner with other keys before the signing account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  file: src/BHBRedeemableToken.sol
  line: 326
  has: .recover(authorizerSignature) == mintAuthorizer
  says: the mint signature is recovered with ECDSA and compared with the stored mint authorizer
  for:
  - evidence-1
  - justification
  - what
- id: ressig
  source: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  file: src/BHBRedeemableToken.sol
  line: 293
  has: .recover(signerSignature) == reserveSigner
  says: the reserve signature is recovered with ECDSA and compared with the stored reserve signer
  for:
  - evidence-2
  - justification
  - what
- id: setauth
  source: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  file: src/BHBRedeemableToken.sol
  lines:
  - 205
  - 209
  has: function setMintAuthorizer(address v) external onlyOwner
  says: only the owner replaces the stored mint authorizer
  for:
  - action
  - evidence-3
  - justification
- id: setres
  source: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  file: src/BHBRedeemableToken.sol
  lines:
  - 211
  - 215
  has: function setReserveSigner(address v) external onlyOwner
  says: only the owner replaces the stored reserve signer
  for:
  - action
  - justification
- id: freshreq
  source: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  file: src/BHBRedeemableToken.sol
  line: 318
  has: require(isReserveFresh(), "reserve stale");
  says: minting requires a fresh reserve report
  for:
  - what
- id: owner
  call: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  fn: owner()(address)
  is: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  says: the owner
  for:
  - justification
  - what
- id: auth
  call: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  fn: mintAuthorizer()(address)
  is: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  says: the stored mint authorizer is the owner's account
  for:
  - what
- id: rsigner
  call: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  fn: reserveSigner()(address)
  is: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  says: the stored reserve signer is the owner's account
  for:
  - what
- id: paused
  call: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: fresh
  call: '0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9'
  fn: isReserveFresh()(bool)
  is: false
  says: the last reserve report is stale
  for:
  - what
- id: nocode
  code: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  is: empty
  says: the account in all three roles has no code
  for:
  - what
- id: nonce
  nonce: '0x322ae5a09beccb92cf8ef867ca5bd469c3873baa'
  is: 59
  says: that account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x61c21f77, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: stored signer checked with ECDSA only; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: recover-and-compare at lines 293/326, owner-only setters (205-215), one no-code EOA (nonce 59) holds owner/mintAuthorizer/reserveSigner, and the signed path's state (not paused, reserve stale) is read, not assumed."
  claims: "46a9804d722438a7c2533cdc24a8407f143ef257ea65c405b37be47fef6f41f7"
related: []
---

## What happens

BH Token checks the mint authorizer's and the reserve signer's signatures with ECDSA recovery. One account with no code holds both roles and owns the contract. The contract is not paused; minting waits for a fresh reserve report.

## Evidence

- [mintAgainstBhbReserve](https://etherscan.io/address/0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9#code) recovers the authorizer signature with ECDSA and compares it with the stored mint authorizer.
- [attestReserve](https://etherscan.io/address/0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9#code) recovers the reserve signer's signature the same way.
- [setMintAuthorizer](https://etherscan.io/address/0x61c21f776bd9074b8fb073b5d8bd0aace1a750d9#code) replaces the stored mint authorizer and is restricted to the owner.

## Reviewer notes

### Mechanism

mintsig and ressig show the two signatures recovered with ECDSA and compared with the stored mint authorizer and reserve signer. setauth and setres show the owner-only setters; owner, auth and rsigner show one account in all three roles. nocode and nonce show that account has no code and has sent transactions. paused, fresh and freshreq show the state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with real code: mintsig and ressig show only a recover-and-compare.
- Ruled out: A reserve report is not blocked while the reserve is stale: freshreq shows only minting requires a fresh reserve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
