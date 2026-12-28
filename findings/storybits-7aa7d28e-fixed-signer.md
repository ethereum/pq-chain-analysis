---
id: storybits-7aa7d28e-fixed-signer
format: 2
title: StoryBits minting stops if its fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  name: StoryBits
  code: verified
  code_url: https://etherscan.io/address/0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x409062a018e3355f158f0d13df222e161df92d79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or deploy a new minter with a replaceable signer before
  moving it.
evidence_level: source
checks:
- id: recover
  source: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  file: StoryBits.sol
  line: 1256
  has: address signer = ecrecover(hash, v, r, s);
  says: safeMint recovers the signer of the minting signature
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  file: StoryBits.sol
  line: 1257
  has: require(signer == 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF);
  says: the recovered address must equal a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x005199627e4aea0ba8c85c2d182fe8852bcfedef'
  is: delegation
  says: the signer is an EOA with an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: sale
  call: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  fn: saleIsActive()(bool)
  is: 'true'
  says: the sale is open
  for:
  - what
- id: minted
  call: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  fn: tokensMinted()(uint256)
  is: '4'
  says: 4 tokens are minted
  for:
  - what
- id: max
  call: '0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e'
  fn: maxNfts()(uint256)
  is: '50000'
  says: the cap is 50,000
  for:
  - what
- id: "who-sends"
  source: "0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e"
  file: "StoryBits.sol"
  line: 1262
  has: "_safeMint(msg.sender, tokensMinted);"
  says: "safeMint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-7aa7d28e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StoryBits (verified): safeMint accepts only a signature from one address fixed in the code (lines
    1256-1257), no setter, no other mint path; the signer is an EOA with an EIP-7702 delegation, which still recovers.
    Re-rated from MEDIUM to INFORMATIONAL PQ-17; sale open, 4 of 50,000 minted, holds 0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint (StoryBits.sol:1256-1257) requires ecrecover to equal a hardcoded signer; no other mint path or setter exists; signer is a 7702 delegation, sale open"
  claims: "d535336a60d6d42485c27365e4c16f31e0c3870555005e39e04d0936356ab1d4"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "1a9a7ccf8d7c9399472437ba6380aac26b87d90df231af5f492b7a51993908b4"
related: []
---

## What happens

StoryBits mints an NFT only with a server signature that recovers to one address written into the code. If that address's account takes real code, minting stops. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The sale is open and 4 of 50,000 tokens are minted.

## Evidence

- [safeMint](https://repo.sourcify.dev/contracts/full_match/1/0x7aa7d28eb17d3555ce8d0974f9006fe670f53e1e/) recovers the signature and requires it to equal one fixed address.

## Reviewer notes

### Mechanism

safeMint (lines 1249-1265) requires saleIsActive, hashes timestampMsg as an Ethereum signed message, recovers it with ecrecover (line 1256) and requires the result to equal the constant 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF (line 1257). No function changes that address; the contract is not a proxy. At the block the signer holds an EIP-7702 delegation, which still recovers under EIP-8151. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter or ERC-1271 path for the signer: the contract has none, only withdraw and flipSaleState as owner functions (lines 1238-1245).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a closed sale: saleIsActive is true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
