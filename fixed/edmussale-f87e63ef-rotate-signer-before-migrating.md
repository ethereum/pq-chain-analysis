---
id: edmussale-f87e63ef-rotate-signer-before-migrating
format: 2
title: EdmusSale presale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the signer takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  name: EdmusSale
  code: verified
  code_url: https://etherscan.io/address/0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3#code
  copies: 1
  admin: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with a new key before the signer's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  file: contracts/EdmusSale.sol
  line: 87
  has: return signedMessageHash.recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  file: contracts/EdmusSale.sol
  lines:
  - 105
  - 118
  has: '|| isValidSignature(to, signature),'
  says: preMint accepts a buyer with a valid signature, a Merkle proof or the collection
  for:
  - justification
  - what
- id: setter
  source: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  file: contracts/EdmusSale.sol
  lines:
  - 262
  - 264
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: publicmint
  source: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  file: contracts/EdmusSale.sol
  lines:
  - 137
  - 148
  has: phase == Phase.Sale
  says: publicMint works in the Sale phase and asks for no signature
  for:
  - what
- id: phase
  call: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  fn: phase()(uint8)
  is: 2
  says: the sale is in phase 2, Sale, so preMint is closed
  for:
  - what
- id: signer
  call: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  fn: signer()(address)
  is: '0x3e756adb282c14c758b325cad017c46da532e190'
  says: the stored signer
  for:
  - evidence-1
- id: signercode
  code: '0x3e756adb282c14c758b325cad017c46da532e190'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: owner
  call: '0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3'
  fn: owner()(address)
  is: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
  is: empty
  says: the owner is an account without code, so it can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x31335e9ef9b6f14cd9c24c62cf261e7f8e02c726'
  is: 132
  says: the owner has sent 132 transactions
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
- who: r-f87e63ef, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EdmusSale presale signer must rotate before its account takes real code. EdmusSale lets a buyer mint
    in the presale when a stored signer key has signed their address; the owner can replace that key. A signer account
    that takes real code stops counting; an EIP-7702 delegation keeps working. The sale is in its public phase now.
    Call setSigner with a new key before the signer''s account takes real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

EdmusSale lets a buyer mint in the presale when a stored signer key has signed their address; the owner can replace that key. A signer account that takes real code stops counting; an EIP-7702 delegation keeps working. The sale is in its public phase now.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3#code) recovers the signer with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0xf87e63eff3d08b33478caa073befb2dcb9a6a9c3#code) replaces the key. It is owner-only, and the owner is an account without real code that has sent 132 transactions.

## Reviewer notes

### Mechanism

isValidSignature (EdmusSale.sol lines 80-88) hashes (account, this contract, cards contract), recovers the signer with OpenZeppelin ECDSA and compares it with the stored signer. preMint (lines 90-118) accepts a buyer that holds the partner collection, has a Merkle proof, or has a valid signature, and only while the phase is PreSale. setSigner (lines 262-264) is onlyOwner. At the block the signer and the owner are accounts without code, the phase is Sale (2), and publicMint needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature has none (lines 80-88).
- Ruled out: a direct path: in preMint a buyer can also use the Merkle proof or hold the collection (lines 105-118), and in the Sale phase publicMint needs no signature (lines 137-148), so a lost signature does not stop buying.
- Ruled out: key state: the signer is set and has no code at the block; the contract is the sale itself, not unused implementation code.
- Ruled out: path closed for good: the owner is a live account and setPhase (line 289) can return the sale to PreSale.
- Ruled out: a rated issue beside it: no gas amount is fixed in the code; the one call in the last 90 days is a Multicall3 call that recovered nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
