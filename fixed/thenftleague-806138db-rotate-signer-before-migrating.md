---
id: thenftleague-806138db-rotate-signer-before-migrating
format: 2
title: NFT League whitelist mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer, and the public
  sale is open.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  name: TheNFTLeague
  code: verified
  code_url: https://etherscan.io/address/0x806138db9a18f06c3c22c18b102b1468dad2bb78#code
  copies: 1
  admin: '0xab1329c8a628ffb8f71bfe667c8597da3998e1ff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  file: contracts/TNL.sol
  line: 142
  has: ).recover(signature),
  says: whitelistMint recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  file: contracts/TNL.sol
  line: 136
  has: signerAddress ==
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  file: contracts/TNL.sol
  line: 92
  has: function setSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  fn: owner()(address)
  is: '0xab1329c8a628ffb8f71bfe667c8597da3998e1ff'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xab1329c8a628ffb8f71bfe667c8597da3998e1ff'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
- id: publicsale
  call: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  fn: publicSale()(bool)
  is: 'true'
  says: the public sale is open at the block
  for:
  - justification
  - what
- id: open
  source: '0x806138db9a18f06c3c22c18b102b1468dad2bb78'
  file: contracts/TNL.sol
  line: 96
  has: function publicMint(uint256 quantity) public payable whenNotPaused {
  says: public minting asks for no signature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-806138db, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT League whitelist mint stops if its signer moves to real code. The NFT League mint accepts a whitelist
    signature only if ECDSA recovers it to one stored signer key. If that key''s account takes real code, whitelist
    mints revert; an EIP-7702 delegation keeps working. The owner can set a new signer, and the public sale is open
    without a signature. Replace the signer with setSignerAddress before moving the signer''s account to real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The NFT League mint accepts a whitelist signature only if ECDSA recovers it to one stored signer key. If that key's account takes real code, whitelist mints revert; an EIP-7702 delegation keeps working. The owner can set a new signer, and the public sale is open without a signature.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x806138db9a18f06c3c22c18b102b1468dad2bb78#code) requires the ECDSA-recovered address to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x806138db9a18f06c3c22c18b102b1468dad2bb78#code) lets the owner replace the signer; the owner is an account without real code.

## Reviewer notes

### Mechanism

whitelistMint (TNL.sol, lines 130-154) hashes the caller's address, recovers the signature with ECDSA and requires the result to equal signerAddress (lines 135-144). signerAddress is private, set in the constructor and replaced by setSignerAddress (lines 92-94, onlyOwner). At the block the signer (storage slot 14) and the owner are the same account, 0xab13...e1ff, which has no code (nonce 1583). EIP-8151 makes ecrecover return nothing for a recovered account with real code, so the require at line 136 fails for that key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint has none (lines 130-154).
- Ruled out: a direct path: publicMint, claimMint, packMint and claimPackMint need no signature, and publicSale is true and the contract unpaused at the block; whitelistMint charges the same price (lines 96-107, 151).
- Ruled out: breaks by itself: the signer is an account without code and the dossier shows no recoveries by this address; the two calls in the last 90 days recovered nothing.
- Ruled out: a replay: the dossier lists none; its two latest transactions are self-calls of another account that recovered nothing here, not cited.
- Ruled out: value: the contract holds 0 ETH; withdraw forwards the balance to a fixed safe, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
