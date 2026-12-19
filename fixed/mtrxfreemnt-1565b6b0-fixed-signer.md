---
id: mtrxfreemnt-1565b6b0-fixed-signer
format: 2
title: MTRXFREEMNT minting stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the signer is fixed in the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e'
  name: MTRXFREEMNT
  code: verified
  code_url: https://etherscan.io/address/0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x136caa995d37007682958c70770c71747794184e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the mint signer's account free of real code; to move it, deploy a new collection with a new signer
  first.
evidence_level: source
checks:
- id: recover
  source: '0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e'
  file: MTRXFREEMNT.SOL
  line: 30
  has: require(recoverSigner(ethSignedMessageHash, signature) == signer, "Invalid signature");
  says: mint requires the ECDSA-recovered address to equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e'
  file: MTRXFREEMNT.SOL
  line: 13
  has: address public immutable signer = 0x20b1897FfEb6883533851FA4a8C6b1712239A152;
  says: the signer is fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter
  source: '0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e'
  file: MTRXFREEMNT.SOL
  lines:
  - 58
  - 72
  has: function withdraw() external onlyOwner {
  says: the owner functions set URI, extension and price and withdraw; none sets the signer or mints
  for:
  - action
  - what
- id: supply
  call: '0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: signer-eoa
  code: '0x20b1897ffeb6883533851fa4a8c6b1712239a152'
  is: empty
  says: the signer has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1565b6b0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MTRX free mint (verified): minting needs a signature from one signer fixed in the code (line
    13, checked at line 30), with no setter and no ERC-1271 path; the owner cannot replace it or mint. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17 (a migration notice). Nothing minted, holds 0 ETH; signer and owner plain.
    The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MTRXFREEMNT.SOL:22-34) requires ecrecover == immutable signer (line 13); no setter, owner mint or ERC-1271 path; checks back supply 0 and signer EOA"
  claims: "efff7e9d04790cfd1d2514108c708a38ff9d31f0e9ee63ed488fdea050fc6455"
related: []
---

## What happens

This NFT collection mints only to callers who present an ECDSA signature from one signer fixed in the code. If that signer's account takes real code, minting stops; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [mint](https://etherscan.io/address/0x1565b6b03121ef2707874781ba3a33dfb2dc4a9e#code) requires the recovered address to equal the immutable signer.

## Reviewer notes

### Mechanism

mint (MTRXFREEMNT.SOL lines 22-34) hashes msg.sender, recovers the signature with ecrecover (lines 36-39) and requires the result to equal signer, an immutable set to 0x20b1897FfEb6883533851FA4a8C6b1712239A152 (line 13). _safeMint is called only from mint. The owner can change the price, URI and withdraw, but has no setter for the signer and no mint of its own. At the block the signer is an account with no code and nonce 0, totalSupply is 0 and the price is 50 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second mint path: mint is the only caller of _safeMint and compares ecrecover's result only (lines 22-39).
- Ruled out: a signer setter: the signer is immutable (line 13) and no function writes it.
- Ruled out: a closed path: totalSupply is 0 of 888 and the owner is live, so the sale can still run.
- Ruled out: a gas fault: ecrecover is called by Solidity with all gas forwarded (line 38).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
