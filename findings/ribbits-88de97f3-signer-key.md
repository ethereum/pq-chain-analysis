---
id: ribbits-88de97f3-signer-key
format: 2
title: "Ribbits NFTs mint on one fixed ECDSA key"
status: confirmed
severity: LOW
justification: "A forged signature only mints this collection's NFTs; nothing its holders own can be taken."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x88de97f33a442ff748e29badd502617100023a42"
  name: "Ribbits"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Don't rely on this mint to limit supply once the notary key can be forged; a new collection needs another scheme."
evidence_level: source
checks:
- id: "recover"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 23
  has: "require(notary == ecrecover(msgHash, v, r, s), \"Invalid Notarization\");"
  says: "the recovered address must equal the stored notary"
  for:
  - evidence-1
  - what
- id: "notarydecl"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 11
  has: "address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;"
  says: "the notary is a state variable set at deployment; no function writes it"
  for:
  - evidence-1
  - what
- id: "spin"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 35
  has: "uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);"
  says: "spinWheel checks the notary signature before it mints"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "devmint"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 22
  has: "require(totalMinted == 0, \"One Time Function\");"
  says: "devMint works only while nothing is minted"
  for:
  - evidence-2
  - what
- id: "supply"
  call: "0x88de97f33a442ff748e29badd502617100023a42"
  fn: "totalSupply()(uint256)"
  args: []
  is: "24"
  says: "24 tokens are minted at the block, so devMint is spent"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "notaryslot"
  storage: "0x88de97f33a442ff748e29badd502617100023a42"
  slot: "0x0"
  is: "0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  says: "the notary stored at the block is 0xf9c2...261b"
  for:
  - what
- id: "owner-now"
  call: "0x88de97f33a442ff748e29badd502617100023a42"
  fn: "owner()(address)"
  is: "0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spinWheel requires ecrecover to equal the fixed notary (StarLoop.sol 23), devMint is spent (24 minted) and no function writes the notary; a forgery only mints NFTs, so LOW."
  claims: "5d97225446f1f7e4b295227ada83f8e07c23273be161e9c2b3f44f7776e91e72"
related:
- ribbits-88de97f3-fixed-signer
---

## What happens

Ribbits mints its NFTs to whoever brings a signature of one notary key, recovered with ECDSA. The key is fixed at deployment. A quantum attacker who derives it can mint NFTs of this collection to itself, but can't take anyone's.

## Evidence

- [processVrfSigned](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) requires the ECDSA-recovered address to equal the stored notary.
- [spinWheel](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) checks that signature before it mints; the one-time devMint is spent (24 minted).

## Reviewer notes

### Mechanism

spinWheel (Ribbits.sol, line 35) calls processVrfSigned (StarLoop.sol, lines 14-26), which hashes q, bytemap and nstamp, requires ecrecover of (v, r, s) to equal the stored notary (line 23) and the timestamp to be within expiry of nstamp (line 24), then mints a tokens to the caller (Ribbits.sol line 41). Rated LOW (exposure rubric): the forged signature mints an NFT and moves nothing that anyone holds.

### Checks

- eth_getCode at block 26,700,000: 7,050 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5
- Sourcify for 0x88de97f33a442ff748e29badd502617100023a42: verified, name Ribbits
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
