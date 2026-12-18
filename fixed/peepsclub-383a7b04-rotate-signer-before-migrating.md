---
id: peepsclub-383a7b04-rotate-signer-before-migrating
format: 2
title: Peeps Club passport mints stop if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Passport mints stop if the signer account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  name: PeepsClub
  code: verified
  code_url: https://etherscan.io/address/0x383a7b0488756b5618f4ce2bcbc608ad48f09a57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before the signing account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  file: contracts/Signable.sol
  line: 46
  has: return keccak256(data).toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the signer address
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  file: contracts/PeepsClub.sol
  lines:
  - 54
  - 56
  has: signed(abi.encodePacked(msg.sender, nonce, uri), signature)
  says: passportMint requires the signature, burns the caller's passport and mints the Peep
  for:
  - what
- id: rotate
  source: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  file: contracts/Signable.sol
  lines:
  - 31
  - 33
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  fn: owner()(address)
  is: '0x00FDf663b8fD151A5c3c8D528DC8a3f65Cd5eb7c'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x383a7b0488756b5618f4ce2bcbc608ad48f09a57'
  fn: signer()(address)
  is: '0x94f3cac88e23A9A816c39bD48F588e0423838238'
  says: a signer key is set
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-383a7b04, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Peeps Club passport mints stop if the signer account takes real code. PeepsClub mints a Peep for
    a passport holder when the stored signer key signs the request with ECDSA. If that key''s account takes real
    code, passport mints fail; the owner can set a new key, and an EIP-7702 delegation keeps working. Replace the
    signer with setSigner before the signing account moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from
    the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

PeepsClub mints a Peep for a passport holder when the stored signer key signs the request with ECDSA. If that key's account takes real code, passport mints fail; the owner can set a new key, and an EIP-7702 delegation keeps working.

## Evidence

- [Signable](https://etherscan.io/address/0x383a7b0488756b5618f4ce2bcbc608ad48f09a57#code) recovers the mint signature with ECDSA and compares it with the stored signer, which setSigner changes.
- [The stored signer](https://etherscan.io/address/0x94f3cac88e23a9a816c39bd48f588e0423838238) is an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

passportMint (PeepsClub.sol, lines 50-56) carries the signed modifier, which calls _verify with the stored signer (Signable.sol, lines 22-25). _verify recovers the address from the signature with ECDSA and compares it with that signer (line 46). There is no ERC-1271 path. setSigner (lines 31-33) replaces the signer and is onlyOwner; the owner at the block is an account with no code that has sent 42 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verify only recovers and compares (Signable.sol, line 46).
- Ruled out: a second mint path: PeepsClub.sol has passportMint as its only external mint function (grep of the verified source).
- Ruled out: an unreachable setter: the owner is a live account with no code, so setSigner can be called.
- Ruled out: the signer is a key held off chain: it has no code and has sent nothing. Whether any passports are still unburned is not read; the study's table shows the last recovery in January 2023 and the only call in 90 days is a setApprovalForAll.
- Ruled out: a path closed for good: the owner can point passportAddr at a new passport with setPassportAddr (PeepsClub.sol, lines 68-70), so the mint path can be reopened; the ECDSA call is the library's, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
