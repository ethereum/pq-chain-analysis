---
id: bayplay-175643d5-rotate-signer-before-migrating
format: 2
title: Bayplay whitelist mints stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can replace the whitelist key with setSigner before it moves to real code; all sales are
  off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  name: Bayplay
  code: verified
  code_url: https://etherscan.io/address/0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x129ee29cc8de925b51f390ddd69bc4b7c3343e28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the whitelist signer with setSigner before its account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  file: contracts/Bayplay.sol
  line: 274
  has: wlSigner ==
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  file: contracts/Bayplay.sol
  line: 280
  has: ).recover(signature);
  says: the signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: use1
  source: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  file: contracts/Bayplay.sol
  line: 112
  has: require(verifySignature(signature, 1)
  says: the first presale mint requires the signature
  for:
  - what
- id: use2
  source: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  file: contracts/Bayplay.sol
  line: 135
  has: require(verifySignature(signature, 2)
  says: the second presale mint requires the signature
  for:
  - what
- id: setter
  source: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  file: contracts/Bayplay.sol
  lines:
  - 67
  - 69
  has: function setSigner(address signer) external onlyOwner
  says: the owner replaces the stored whitelist signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  fn: owner()(address)
  is: '0x129ee29cc8de925b51f390ddd69bc4b7c3343e28'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x129ee29cc8de925b51f390ddd69bc4b7c3343e28'
  min: 86
  says: the owner account has sent at least 86 transactions, so it is in use
  for:
  - evidence-2
- id: sales-off
  call: '0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd'
  fn: getSaleStatus()(bool,bool,bool)
  is:
  - false
  - false
  - false
  says: neither presale nor the public sale is open at the block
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
- who: r-175643d5, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bayplay whitelist mints stop if the signer''s account moves to real code. Bayplay is an NFT mint.
    Its two presales accept a buyer only if a stored whitelist key signed the buyer''s address with ECDSA. If that
    key''s account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. All sales
    are off at this block. Replace the whitelist signer with setSigner before its account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Bayplay is an NFT mint. Its two presales accept a buyer only if a stored whitelist key signed the buyer's address with ECDSA. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. All sales are off at this block.

## Evidence

- [verifySignature](https://etherscan.io/address/0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x175643d579de69c49f9b25e0e9c44ad2b9c9bcfd#code) lets the owner replace that key; the owner is an account that has sent 86 transactions.

## Reviewer notes

### Mechanism

pre1Mint (line 112) and pre2Mint (line 135) call verifySignature, which hashes the caller's address and stage, recovers the signer with ECDSA (OpenZeppelin recover, line 280) and requires it to equal the stored wlSigner (line 274). wlSigner has no getter; its slot holds the address the contract's December 2022 mint signatures recovered to. setSigner (lines 67-69) replaces it, onlyOwner. publicMint takes no signature but is off. setSalesStage and setSalesTime (owner) can reopen the presales.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (lines 269-281).
- Ruled out: a second path past the signature: teamMint is owner-only and publicMint needs no signature but its stage is off at the block; neither lets a presale buyer in.
- Ruled out: a signer already a contract or unset: the stored key's account has empty code at the block (slot 11 read).
- Ruled out: a closed path: the owner is a live account and setSalesStage can switch the presales back on.
- Ruled out: a rated issue beside the notice: no gas amount is fixed, and no signature is checked later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
