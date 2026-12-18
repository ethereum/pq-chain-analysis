---
id: erc721arandomizedcollection-a578e04d-rotate-signer-before-migrating
format: 2
title: BOLT 100 sales stop if the co-signer key moves to real code first
status: confirmed
severity: INFORMATIONAL
justification: Sales and mints need the stored co-signer's ECDSA signature; the live owner can replace or clear
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  name: ERC721ARandomizedCollection
  code: verified
  code_url: https://etherscan.io/address/0x7bbd504b73a45a80a198d0acb39c524408c488e3#code
  proxy_of: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  copies: 1
value:
  usd: 1353
  basis: held
activity: {}
impact: liveness
action: Replace or clear the co-signer with setDualSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: dualcheck
  source: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  file: ERC721ARandomizedCollection.sol
  lines:
  - 2233
  - 2236
  has: hash.recover(dualSignature) == dualSignerAddress
  says: sales and mints require the stored co-signer's ECDSA signature unless it is unset
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  file: ERC721ARandomizedCollection.sol
  line: 2311
  has: _checkHashAndSignatures(hash, seller, signature, dualSignature);
  says: buyToken runs the co-signer check
  for:
  - what
- id: mint
  source: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  file: ERC721ARandomizedCollection.sol
  line: 2797
  has: _checkHashAndSignatures(hash, owner(), signature, dualSignature);
  says: mint runs the co-signer check
  for:
  - what
- id: setter
  source: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  file: ERC721ARandomizedCollection.sol
  lines:
  - 2004
  - 2006
  has: function setDualSigner(address alt) external onlyOwner {
  says: the owner sets the co-signer to any address, zero included
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerset
  call: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  fn: dualSignerAddress()(address)
  is: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  says: a co-signer is set at the block
  for:
  - what
- id: signercode
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the co-signer account has no code
  for:
  - notes
- id: owner
  call: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  fn: owner()(address)
  is: '0x18c65fa586dca38750419bc7332ac92760614a56'
  says: the owner at the block
  for:
  - justification
  - what
- id: ownereoa
  nonce: '0x18c65fa586dca38750419bc7332ac92760614a56'
  min: 5
  says: the owner account has sent transactions
  for:
  - justification
  - what
- id: supply
  call: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  fn: totalSupply()(uint256)
  is: '28'
  says: 28 of 100 tokens minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a578e04d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BOLT 100, ERC721ARandomizedCollection behind implementation 0x7bbd504b (verified): buyToken and
    mint need an ECDSA signature from the stored co-signer dualSignerAddress (0x1baa…6c52, a key account), no ERC-1271;
    the owner, a live key account, replaces or clears it with setDualSigner. A different issue from the settled
    signer-upgrade-only row (the constant VERIFIED_CONTRACT_SIGNER, split setup only). INFORMATIONAL PQ-17 (row
    added at LOW), as the author found and the refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing source and node checks. PQ-17 INFORMATIONAL with liveness impact and a setDualSigner action by a live owner follows the migration-notice rules."
  claims: "8378c3adab57c1cf4eaed10f64604f00d17a10f92478171ec42e32124cd6f2e5"
related: [erc721arandomizedcollection-a578e04d-fixed-signer]
---

## What happens

This NFT collection lets buyers take token sales and mints signed off chain, and each also needs an ECDSA signature from a stored co-signer. If the co-signer's account moves to real code, these sales and mints fail; an EIP-7702 delegation keeps working. The owner can replace or clear the co-signer.

## Evidence

- [_checkHashAndSignatures](https://etherscan.io/address/0x7bbd504b73a45a80a198d0acb39c524408c488e3#code) requires the co-signer's recovered signature unless the co-signer is unset; setDualSigner (owner only) changes it.

## Reviewer notes

### Mechanism

buyToken (line 2311) and mint (line 2797) call _checkHashAndSignatures (lines 2222-2236), which recovers the seller's or owner's signature and, when dualSignerAddress is not zero, requires hash.recover(dualSignature) == dualSignerAddress. mintAllow (lines 2687-2693) accepts the dual signer as an alternative to the owner. setDualSigner (lines 2004-2006, onlyOwner) sets dualSignerAddress to any value, zero included. At the block dualSignerAddress is 0x1baa..6c52, an account with no code, and the owner is an account with no code that has sent transactions. Mint is not sold out (28 of 100).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the co-signer: _checkHashAndSignatures compares the ECDSA recovery only (lines 2222-2236).
- Ruled out: a fixed gas amount: recovery uses Solidity ecrecover through OpenZeppelin ECDSA (line 1577), which forwards all gas.
- Ruled out: the settled signer-upgrade-only row: that is the constant VERIFIED_CONTRACT_SIGNER checked in split initialization (line 1880), which no function changes; this row is the stored dualSignerAddress, which setDualSigner changes, though it holds the same address today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
