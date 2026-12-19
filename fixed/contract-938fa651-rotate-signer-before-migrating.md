---
id: contract-938fa651-rotate-signer-before-migrating
format: 2
title: NFT claim signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop once the signer's account takes real code; the owner can store a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  code: bytecode
  code_url: https://etherscan.io/address/0x938fa6510e2eb8f9d7088794e472683b89132d1c#code
  copies: 2
  family: 613d1d7796d2580eef78f5e6f0cf464d
  upgradeable: 'no'
  admin: '0x42a6bad4ba3e6a3ac5e14935f55ee1acfbceb049'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Store a new claim signer with setClaimSigner before moving the owner account, which is also the signer,
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  has: 600954909150611a77906001600160a01b03166119ca565b1415
  says: the stored value in slot 9 is compared with the recovered address, and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature function exists to ask a signer with real code
  for:
  - what
- id: signer
  call: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  fn: claimSigner()(address)
  is: '0x42a6bad4ba3e6a3ac5e14935f55ee1acfbceb049'
  says: the stored claim signer
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  fn: owner()(address)
  is: '0x42a6bad4ba3e6a3ac5e14935f55ee1acfbceb049'
  says: the owner is the same account as the claim signer
  for:
  - action
  - what
- id: setter
  bytecode: '0x938fa6510e2eb8f9d7088794e472683b89132d1c'
  has: 6008546001600160a01b0391908216330361096d57166001600160601b0360a01b6009541617600955
  says: setClaimSigner writes slot 9 and reverts unless the caller is the owner in slot 8
  for:
  - action
  - justification
  - what
- id: plain
  code: '0x42a6bad4ba3e6a3ac5e14935f55ee1acfbceb049'
  is: empty
  says: the signer's account holds no code at the block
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
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT claim signer must be rotated before its account takes real code. This NFT contract accepts a
    claim only if the stored claim signer signed it with ECDSA. If the signer''s account moves to real code, its
    signatures stop counting and claims revert; an EIP-7702 delegation keeps working. The owner, the same account
    as the signer, can store a new signer. Store a new claim signer with setClaimSigner before moving the owner
    account, which is also the signer, INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure,
    objections kept as the reader''s notes, none a failing part: activity: card says 0 transactions in 90 days with
    $0 held, which meets AGENTS.md drop rule, yet the study row records 1 call on 2026-10-10 (inside 90 days); which
    figure is right is unestablished; path-closed: could not check whether claiming is still open (unverified code,
    unnamed revert 0x0b4297b0); card should state dormancy if none. The owner can also act through owner-gated 0xdc47c02a,
    not mentioned.'
related: []
---

## What happens

This NFT contract accepts a claim only if the stored claim signer signed it with ECDSA. If the signer's account moves to real code, its signatures stop counting and claims revert; an EIP-7702 delegation keeps working. The owner, the same account as the signer, can store a new signer.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x938fa6510e2eb8f9d7088794e472683b89132d1c#code) calls ecrecover and requires the recovered address to equal the stored claim signer.

## Reviewer notes

### Mechanism

Unverified code, read from the deployed bytecode. The claim function (selector 0xb93d3385) builds an EIP-712 digest, recovers the signer with OpenZeppelin-style ECDSA (one ecrecover call forwarding all gas), requires the recovered address to be non-zero and equal to storage slot 9 (the claim signer), then marks the claim used. setClaimSigner(address) (0xfed80d43) writes slot 9 and reverts unless the caller is the owner (slot 8). At the block the signer and the owner are the same plain account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: the selector 0x1626ba7e is absent from the bytecode, and the single ecrecover call is the only signature check.
- Ruled out: a fixed gas amount at the recovery: the call forwards all gas (GAS before STATICCALL).
- Ruled out: an unset key: the claim signer is set and is an account with no code at the block.
- Ruled out: another copy: the dossier says one more address runs the same code; this card is about this address only.
- Ruled out: a rated issue beside the notice: nothing here fails under the change when nobody migrates; the replay list is empty.

### Questions

- Is the claim function still used? The dossier counts one call in 90 days in one table and none in another; the card does not say whether claims are still being issued.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
