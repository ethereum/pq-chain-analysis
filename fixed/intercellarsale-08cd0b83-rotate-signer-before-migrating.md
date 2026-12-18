---
id: intercellarsale-08cd0b83-rotate-signer-before-migrating
format: 2
title: Bottle sale pre-mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Pre-sale signatures stop counting once the signer takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  name: IntercellarSale
  code: verified
  code_url: https://etherscan.io/address/0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697#code
  copies: 2
  family: 918e7fc5797d8d61bc5861bc742749e9
  upgradeable: 'no'
  admin: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  file: contracts/IntercellarSale.sol
  line: 63
  has: return signedMessageHash.recover(signature) == signer;
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  file: contracts/IntercellarSale.sol
  line: 89
  has: '|| isValidSignature(to, signature)'
  says: preMint admits a buyer whose address the signer signed
  for:
  - what
- id: phase
  call: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  fn: currentPhase()(uint8)
  is: 2
  says: the sale is in phase 2
  for:
  - what
- id: enum
  source: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  file: contracts/IntercellarSale.sol
  lines:
  - 17
  - 21
  has: PublicSale
  says: phase 2 is the public sale; preMint requires the pre-mint phase (line 75)
  for:
  - what
- id: setphase
  source: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  file: contracts/IntercellarSale.sol
  line: 198
  has: function setPhase(Phase _phase) public onlyOwner
  says: the owner sets the phase
  for:
  - what
- id: signer
  call: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  fn: signer()(address)
  is: '0x3e756adb282c14c758b325cad017c46da532e190'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  file: contracts/IntercellarSale.sol
  line: 173
  has: function setSigner(address _signer) external onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697'
  fn: owner()(address)
  is: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
  says: the owner
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
  is: empty
  says: the owner is an account without code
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
- who: r-08cd0b83, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bottle sale pre-mint signer must be replaced before its account takes real code. This bottle sale
    admits a pre-sale buyer when a stored signer key signs the buyer''s address with ECDSA. It is in its public
    phase now, so the pre-sale is closed; the owner can reopen it. If the signer''s account takes real code, its
    signatures stop counting; an EIP-7702 delegation keeps working. Call setSigner with a new key before the current
    signer''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This bottle sale admits a pre-sale buyer when a stored signer key signs the buyer's address with ECDSA. It is in its public phase now, so the pre-sale is closed; the owner can reopen it. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697#code) compares the recovered address with the stored signer.
- [setSigner](https://etherscan.io/address/0x08cd0b83bd892fd3cfcf63779efcf3bdc53c7697#code) lets the owner, an account without code, replace that signer.

## Reviewer notes

### Mechanism

preMint (IntercellarSale.sol lines 66-95) requires currentPhase == PreMint, then admits the buyer if they hold the collection NFT (isCollectionHolders is true), prove a Merkle leaf (merkleRoot is zero) or isValidSignature(to, signature) holds. isValidSignature (lines 56-64) recovers the signer of keccak(account, this, bottle) with OpenZeppelin ECDSA and compares it with the stored signer; there is no ERC-1271 branch. setSigner (173-175) is onlyOwner and replaces it. At the block the phase is PublicSale (2), where publicMint needs no signature, so nothing fails today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature has none (lines 56-64).
- Ruled out: a second signature path or a signer set: one stored key, one setter, no upgrade (the contract is not a proxy).
- Ruled out: the signed path is closed for good: the owner is an account without code that has sent 132 transactions, and setPhase is onlyOwner, so it can reopen the pre-sale.
- Ruled out: something that fails with nobody migrating: the code has no fixed gas amount and the only recovery is the signer comparison.
- Ruled out: the one call in the last 90 days (tx 0xacb42a09...) is release(address) of the payment splitter, not a mint or a signature.
- Ruled out: the sale holds no ETH or tokens at the block; the other address running this code was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
