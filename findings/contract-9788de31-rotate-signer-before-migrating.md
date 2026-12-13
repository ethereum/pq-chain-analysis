---
id: contract-9788de31-rotate-signer-before-migrating
format: 2
title: Claim contract's NFT link signer is unset; a new one must avoid real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer is set and its account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1#code
  copies: 2
  family: db4f55645f6e6f416fadd106a24ebef7
  upgradeable: 'no'
  admin: '0x70417fa3ff169d4e2de6a60f2d559cd4f75cf956'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set the UUID signer with setUUIDSigner, and replace it with a new key before that key's account moves to
  real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 6020600160805f60015afa5191505f606052806040523d610d79575b
  says: the code calls the ecrecover precompile with all remaining gas and reverts when it returns nothing
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 7b19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed message prefix
  for:
  - what
- id: compare
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 6862dc72c6d15e6284e1549091506001600160a01b0316806119cf836119ca61012089018961300a565b612074565b6001600160a01b0316146119f657604051638baa579f
  says: the recovered address must equal the signer stored at slot 0x62dc72c6d15e6284e1, else the claim reverts
  for:
  - evidence-1
  - what
- id: unset
  storage: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  slot: '0x62dc72c6d15e6284e1'
  is: '0x0'
  says: no UUID signer is stored at the block
  for:
  - evidence-1
  - justification
  - what
- id: getter
  call: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  fn: uuidSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: uuidSigner() returns the zero address
  for:
  - evidence-1
- id: rotate
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 5b6110036112c2565b61100b61127d565b6862dc72c6d15e6284e18054
  says: setUUIDSigner passes the owner check and writes the signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sel
  selector: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  fn: setUUIDSigner(address)
  says: setUUIDSigner is in the code
  for:
  - evidence-2
- id: onlyowner
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 5b5f546001600160a01b03163314610b275760405163118cdaa7
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  fn: owner()(address)
  is: '0x70417fa3ff169d4e2de6a60f2d559cd4f75cf956'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x70417fa3ff169d4e2de6a60f2d559cd4f75cf956'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x70417fa3ff169d4e2de6a60f2d559cd4f75cf956'
  is: 35
  says: the owner has sent 35 transactions
  for:
  - evidence-2
- id: linked-needs-sig
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 146118ec576040516341ba517160e11b815260040160405180910390fd5b61193256
  says: an already-linked NFT whose link matches jumps to 0x1932, the signed-hash and signer check, not past it
  for:
  - what
- id: firstuse-needs-sig
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 208784013582529092529020555b5f611970
  says: the first-use branch stores the link and falls into the same block at 0x1932
  for:
  - what
- id: sig-block
  bytecode: '0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1'
  has: 5b5f61197060408501356119486020870187612c63565b
  says: the block at 0x1932 builds the hash of the UUID, NFT and token id that is signed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9788de31, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signature is required on every claim that carries a UUID, not only on first use;
    an already-linked NFT also goes through the signer check; what-2 and action: setNFTToUUID is not an alternative;
    a claim for an NFT the owner linked still needs the UUID signer''s signature, so the only remedy is setUUIDSigner
    to an account without real code; direct-path: no path lets a UUID claim skip the signature; the card should
    say UUID claims are closed until a signer is set, while claims without a  (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the claim contract accepts
    a claim carrying a UUID only with an ECDSA signature from the UUID signer (slot 0x62dc72c6d15e6284e1), which
    is unset at the block; the live owner sets it with setUUIDSigner. Corrections from the refuter''s objections,
    checked in the disassembly: the signature is needed on every UUID claim, not only on first link (both branches
    reach 0x1932), so setNFTToUUID is not an alternative and the card and action now name only setUUIDSigner.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: both link branches reach the signed-hash check at 0x1932, which requires the stored UUID signer (zero at the block), and setUUIDSigner is owner-only with a live owner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "c28d692eff52ee1d2c5ac02e971cb52e707fcd77e59fb7c8446c7dc82cb7bb54"
related: []
---

## What happens

It accepts a claim carrying a UUID only with an ECDSA signature from one stored signer key, even for a linked NFT. No signer is set at this block, so these claims stay closed until the owner sets one. A signer whose account takes real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1#code) recovers the signer with ECDSA and reverts unless it equals the stored signer, which is zero at this block.
- [setUUIDSigner](https://etherscan.io/address/0x9788de3108a6d8a407cedd43c6043fc7c4f9e7b1#code) is owner-only; the owner is a plain account with 35 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x8ebe7524 (claim, at 0x148e) loops over claim entries, checks a Merkle proof against the stored root, and for an entry keyed by an NFT reads mapping[nft][tokenId] at base slot 0x62dc72c6d15e6284e3. If it is zero, it stores the uuid; if it is set, it requires the stored uuid to match. Both branches then reach 0x1932, which hashes (nft, tokenId, uuid), applies the EIP-191 prefix, recovers with the precompile forwarding all gas (0x20cc), and requires the result to equal slot 0x62dc72c6d15e6284e1 (uuidSigner(), 0x81b5d661), else reverts 0x8baa579f. setUUIDSigner (0xce271616, body 0x0ffb) and setNFTToUUID (0xddeedcc3, body 0x1155, writes the same mapping) both pass the owner check at 0x12c2 (slot 0 == caller, else 0x118cdaa7). The owner is an EOA with nonce 35. The signer slot reads zero at the block, so the signature branch cannot succeed until the owner sets a signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: the signature branch compares the recovered address with the stored signer and has no call to the signer (0x19a1-0x19f5).
- Ruled out: A fixed gas amount: the recovery passes GAS to the precompile (0x20d5), so the change's higher price breaks nothing by itself.
- Ruled out: The old note named setManager as the key's setter: the key the code checks is the UUID signer, set by setUUIDSigner; setManager sets another role.
- Ruled out: Path closed for good: the signer is unset, but the owner is a live account that can set one, so the notice still applies.
- Ruled out: The delegate registry calls at 0x20f4 (delegate.xyz) check who may claim for a wallet, not a signature.
- Ruled out: setNFTToUUID as a way around the signer: a claim for an NFT already linked still jumps to the signer check at 0x1932 (0x18ec), so only setUUIDSigner restores UUID claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
