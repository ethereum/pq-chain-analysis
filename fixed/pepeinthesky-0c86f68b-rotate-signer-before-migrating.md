---
id: pepeinthesky-0c86f68b-rotate-signer-before-migrating
format: 2
title: Skylist mint stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  name: PepeInTheSky
  code: verified
  code_url: https://etherscan.io/address/0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99682bca4fcad73bbe60a5ac8070d2fb5c8d56d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSignerAddress with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: skylist
  source: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  file: src/PepeInTheSky.sol
  line: 152
  has: if (!verifySignature(signature_, "Skylist")) revert IncorrectSignature();
  says: skylistMint reverts unless verifySignature passes
  for:
  - evidence-1
  - what
- id: verify
  source: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  file: src/PepeInTheSky.sol
  lines:
  - 225
  - 231
  has: )).recover(signature_);
  says: the signature is recovered with ECDSA and compared with signerAddress
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  fn: signerAddress()(address)
  is: '0x1fb208da621d72ccd8d52134bf62ff5540523a9b'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  file: src/PepeInTheSky.sol
  lines:
  - 298
  - 301
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  fn: owner()(address)
  is: '0x99682bca4fcad73bbe60a5ac8070d2fb5c8d56d8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x99682bca4fcad73bbe60a5ac8070d2fb5c8d56d8'
  is: empty
  says: the owner is an account with no code, so it can send the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enum
  source: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  file: src/PepeInTheSky.sol
  lines:
  - 258
  - 262
  has: Public
  says: sale state 2 is Public; skylistMint needs Whitelist (line 151)
  for:
  - what
- id: state
  call: '0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d'
  fn: saleState()(uint8)
  is: 2
  says: the sale state is Public, so the skylist is closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0c86f68b, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Skylist mint stops if its signer''s account moves to real code. The skylist mint accepts callers
    holding an ECDSA signature from one stored signer key. If that signer''s account moves to real code, its signatures
    stop counting; an EIP-7702 delegation keeps working. The owner can replace the key; the skylist is closed now,
    as the public sale is open. Call setSignerAddress with a new key before the current signer''s account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The skylist mint accepts callers holding an ECDSA signature from one stored signer key. If that signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key; the skylist is closed now, as the public sale is open.

## Evidence

- [skylistMint](https://etherscan.io/address/0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d#code) recovers the signature and compares it with the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x0c86f68bb91baf1dabb3f68f303ec4db93b7353d#code) is owner-only; the owner is an account with no code.

## Reviewer notes

### Mechanism

skylistMint (PepeInTheSky.sol line 151) is open only in sale state Whitelist and calls verifySignature (lines 225-231), which hashes the caller and "Skylist" with the Ethereum signed message prefix, recovers with ECDSA and requires equality with signerAddress. setSignerAddress (line 298) replaces the key, onlyOwner, rejecting the zero address. publicMint and reserve need no signature. At the block the sale state is Public, so skylistMint reverts with InvalidSaleState; setSaleState (onlyOwner) can reopen it. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifySignature has no contract-signer path (lines 225-231).
- Ruled out: Direct call: the skylist has no unsigned path, but publicMint and reserve are unaffected.
- Ruled out: Unset key: signerAddress is set (a plain account with no code at the block).
- Ruled out: Owner dead: the owner is an account with no code that has sent 24 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
