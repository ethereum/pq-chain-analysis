---
id: extractsofsin-c6534538-rotate-signer-before-migrating
format: 2
title: Extracts Of Sin mint stops if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  name: ExtractsOfSin
  code: verified
  code_url: https://etherscan.io/address/0xc65345387a2d86e6adde339102da27241f0e00ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27a554775e113e12aa82bfe534d20fdb44fb5387'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Set a new signing key with setSignatureSigningAddress before the current key's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  file: contracts/ExtractsOfSin.sol
  line: 47
  has: function mint(uint64 count, bytes calldata signature, string calldata nonce) external payable requiresSignature(signature,nonce)
  says: mint requires the signature check
  for:
  - what
- id: recover
  source: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  file: contracts/Signature.sol
  lines:
  - 60
  - 61
  has: if(recoveredAddress != signatureSigningKey) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  file: contracts/Signature.sol
  lines:
  - 39
  - 40
  has: function setSignatureSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: salecheck
  source: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  file: contracts/ExtractsOfSin.sol
  line: 48
  has: if (saleState != SaleState.PUBLIC) revert SaleNotActive();
  says: mint needs the sale to be public
  for:
  - what
- id: setsale
  source: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  file: contracts/ExtractsOfSin.sol
  lines:
  - 80
  - 82
  has: function setSaleState(uint8 state) external onlyOwner {
  says: the owner sets the sale state
  for:
  - what
- id: signer
  storage: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  slot: '0x9'
  is: '0x0000000000000000000000005e14bc6078e75f11776626683d3e0d5c93fcb7de'
  says: the stored signing key is set
  for:
  - action
  - evidence-1
  - what
- id: closed
  call: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  fn: saleState()(uint8)
  is: '0'
  says: the sale is CLOSED at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  fn: owner()(address)
  is: '0x27a554775e113e12aa82bfe534d20fdb44fb5387'
  says: the owner who can replace the key and reopen the sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x27a554775e113e12aa82bfe534d20fdb44fb5387'
  is: 20
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: no1271
  bytecode: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: no1271s
  bytecode: '0xc65345387a2d86e6adde339102da27241f0e00ed'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 constant in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6534538, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the owner can mint without a signature (freeMintToAddress); it should say the public
    mint works only with an ECDSA signature from one stored signing key, which the owner can replace (the card was
    edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Extracts of Sin: the public mint accepts only an ECDSA signature from one stored signing key (no
    ERC-1271); the owner, a live account, can replace it with setSignatureSigningAddress and reopen the closed sale
    (903 of 5,000 minted). PQ-17, INFORMATIONAL. The refuter''s one objection was taken: the owner''s freeMintToAddress
    mints without a signature, so the first sentence now says the public mint; the card was corrected after its
    refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signature.sol:60-61 requires ECDSA recovery to equal signatureSigningKey; owner (nonce 20) can rotate it and reopen the sale; saleState 0 read"
  claims: "ceaab235ac96f2aae507fd2898c087d57643d31c72ceb91c2bd4ab62688604d3"
related: []
---

## What happens

The public mint works only with an ECDSA signature from one stored signing key, which the owner can replace. If that key's account takes real code, mint signatures stop working; an EIP-7702 delegation keeps working. The sale is closed, and the owner can reopen it.

## Evidence

- [requiresSignature](https://etherscan.io/address/0xc65345387a2d86e6adde339102da27241f0e00ed#code) recovers the signer with ECDSA and requires it to equal the stored key.
- [setSignatureSigningAddress](https://etherscan.io/address/0xc65345387a2d86e6adde339102da27241f0e00ed#code) lets the owner replace the key; the sale state is closed.

## Reviewer notes

### Mechanism

mint (ExtractsOfSin.sol line 47) runs the requiresSignature modifier (Signature.sol lines 43-62): it reverts if signatureSigningKey is unset, builds an EIP-712 digest of the caller and a nonce, recovers it with ECDSA (line 60) and reverts unless the result equals signatureSigningKey (line 61). Then mint requires saleState PUBLIC (line 48). setSignatureSigningAddress (Signature.sol line 39) is onlyOwner and replaces the key; setSaleState (line 80) is onlyOwner. At block 26,438,999 the key is 0x5e14bc6078e75f11776626683d3e0d5c93fcb7de (slot 9, an account with no code and nonce 0), the owner is the account 0x27a554775e113e12aa82bfe534d20fdb44fb5387 (no code, nonce 20), saleState is CLOSED, and 903 of 5,000 tokens exist. The owner can also mint with freeMintToAddress without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a path closed for good: the sale is closed but the owner, an account with no code that has sent 20 transactions, can reopen it with setSaleState and replace the key.
- Ruled out: a rated issue: the recovery uses the ECDSA library's plain call with all gas, and a mint signature is checked only in the minting transaction, never later against a party that relied on it.
- Ruled out: the dossier's latest transactions in 90 days are token transfers (safeTransferFrom), not mints; recoveries ran from block 15,137,464 to 18,109,914, all of the stored key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
