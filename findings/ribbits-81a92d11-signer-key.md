---
id: ribbits-81a92d11-signer-key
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
  address: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  name: "Ribbits"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb"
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
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 25
  has: "address signer = ecrecover(prefixedHashMessage, v, r, s);"
  says: "the signer is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 26
  has: "require(notary == signer, \"Invalid Notarization\");"
  says: "the recovered address must equal the stored notary, else the call reverts"
  for:
  - evidence-1
  - what
- id: "notary-src"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 11
  has: "address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;"
  says: "the notary is set at deployment"
  for:
  - evidence-1
  - what
- id: "notary-slot"
  storage: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  slot: "0x0"
  is: "0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  says: "the notary at the block is still the one set at deployment"
  for:
  - evidence-1
- id: "spin"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 36
  has: "uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);"
  says: "spinWheel requires a notarised signature before it mints"
  for:
  - what
  - justification
  - action
- id: "supply"
  call: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  fn: "totalSupply()(uint256)"
  is: 500
  says: "500 minted, below the 6,969 cap, so spinWheel is still open"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  fn: "owner()(address)"
  is: "0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb"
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
  note: "tools/verify_card.py, another model, from --prepare: spinWheel mints only on the fixed notary's ecrecover signature (StarLoop.sol 25-26), the notary slot is unchanged and 500 of 6,969 are minted; a forgery mints NFTs and takes nothing, so LOW."
  claims: "28b0a38dfe75ddec7fee0859d57bde38866ea05825d27aedfcd0a0a272fb0ffa"
related:
- ribbits-81a92d11-fixed-signer
---

## What happens

Ribbits mints its NFTs to whoever brings a signature of one notary key, recovered with ECDSA. The key is fixed at deployment. A quantum attacker who derives it can mint NFTs of this collection to itself, but can't take anyone's.

## Evidence

- The [verified source](https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code) recovers the signer with ecrecover and requires it to equal the notary written at deployment.

## Reviewer notes

### Mechanism

No function of Ribbits, StarLoop, Ownable or ERC721A writes notary, and the contract is not a proxy, so the key cannot be replaced. devMint is one-time and totalSupply is 500, so spinWheel is the only mint path left. Rated LOW (exposure rubric): the forged signature mints an NFT and moves nothing that anyone holds.

### Checks

- eth_getCode at block 26,700,000: 7,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb
- Sourcify for 0x81a92d1177e79c2db1af829094cb7b88f538d042: verified, name Ribbits
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
