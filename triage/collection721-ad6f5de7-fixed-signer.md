---
id: collection721-ad6f5de7-fixed-signer
format: 2
title: NFT mints stop for good if the fixed mint signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xad6f5de7bc59ce100b77d4e44441323141e9b972"
  name: "Collection721"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad6f5de7bc59ce100b77d4e44441323141e9b972#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba"
value:
  usd: 267
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a new collection with a new signer before it moves.
evidence_level: source
checks:
- id: recover
  source: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 347
  - 351
  has: .recover(signature) == state.msgSigner
  says: each mint signature is recovered with ECDSA and must equal the stored msgSigner
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  line: 112
  has: state.msgSigner = args._msgSigner;
  says: the constructor sets the signer; it is the only write of msgSigner in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintonly
  source: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 356
  - 368
  has: onlyPlatformSigned(args.numberOfMint, args.signature, args.message)
  says: mint, the only function that mints, runs the signer check
  for:
  - what
- id: signer
  storage: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  slot: 13
  is: '0x000000000000000000000000daa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: the stored mint signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: mintcount
  call: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  fn: mintCount()(uint256)
  is: 5555
  says: mintCount is 5,555
  for:
  - evidence-2
  - what
- id: tokenid
  call: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  fn: tokenId()(uint256)
  is: 5556
  says: the next token id is 5,556
  for:
  - what
- id: root
  storage: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  slot: 12
  is: '0x43571d3e8995ff26f2f3bab3e1264dfd48eebdd112df8589329680b92371cf63'
  says: a sale config root is set
  for:
  - evidence-2
- id: owner
  call: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  fn: owner()(address)
  is: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  says: the collection's owner
  for:
  - notes
- id: feedest
  storage: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  slot: 10
  is: '0x000000000000000000000000b431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  says: mint payments go to the owner
  for:
  - notes
- id: fees
  source: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  lines:
  - 379
  - 387
  has: payable(state.feeDestination).transfer(
  says: each mint pays the fee destination, less a platform charge; the contract keeps nothing
  for:
  - notes
- id: owner-code
  code: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  is: 422
  says: the owner has sent 422 transactions
  for:
  - notes
- id: signer-nonce
  nonce: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: 0
  says: the signer has never sent a transaction; it is presumed live
  for:
  - notes
- id: who-sends
  source: '0xad6f5de7bc59ce100b77d4e44441323141e9b972'
  file: contracts/hydro/hydro-dftsw/Collection721.sol
  line: 375
  has: mintCountByWallet[msg.sender] += 1;
  says: 'mint acts for its sender: the user sends it with the signature'
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- collection721-7fa48653-fixed-signer
---

## What happens

This NFT collection mints only with an ECDSA signature from one signer key set at deployment; no function replaces it. If that account takes real code, minting stops for good. Minters cannot make it vouch; an EIP-7702 delegation keeps working. 5,555 tokens have been minted here.

## Evidence

- [mint](https://etherscan.io/address/0xad6f5de7bc59ce100b77d4e44441323141e9b972#code) requires the recovered address to equal the stored msgSigner, which only the constructor sets.
- [Read the contract](https://etherscan.io/address/0xad6f5de7bc59ce100b77d4e44441323141e9b972#readContract): mintCount is 5,555, and a sale config root is set.

## Reviewer notes

### Mechanism

Same code as the card collection721-7fa48653-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: mintcount 5555; tokenid 5556; root 0x43571d3e8995ff26f2f3bab3e1264dfd48eebdd112df8589329680b92371cf63.

### Checks

- eth_getCode at block 26,690,000: 14,974 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba
- Sourcify for 0xad6f5de7bc59ce100b77d4e44441323141e9b972: verified, name Collection721
- value at block 26,690,000: 0.00 ETH + 1 priced token = $267

### Questions

- Whether the sale configuration behind the stored root still allows mints; its limits travel in each signed mint and are not read here.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of collection721-7fa48653-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
