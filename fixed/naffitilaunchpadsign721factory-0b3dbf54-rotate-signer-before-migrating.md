---
id: naffitilaunchpadsign721factory-0b3dbf54-rotate-signer-before-migrating
format: 2
title: Naffiti factory refuses new collections if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b3dbf54f87073c30cf28e683155f6abeaa7a478'
  name: NaffitiLaunchPadSign721Factory
  code: verified
  code_url: https://etherscan.io/address/0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e#code
  proxy_of: '0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd770efd4f7085d45695cd7c8bcff7697d1aa4abc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e'
  file: contracts/NaffitiLaunchPadSign721Factory.sol
  lines:
  - 90
  - 91
  has: if (recoverAddress != SIGNER) revert InvalidSignature();
  says: the ticket's signature is recovered with ECDSA and must match the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e'
  file: contracts/NaffitiLaunchPadSign721Factory.sol
  line: 94
  has: NaffitiLaunchPadSign721 collectionAddress = new NaffitiLaunchPadSign721(
  says: a passing ticket deploys a new NFT collection
  for:
  - what
- id: setsigner
  source: '0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e'
  file: contracts/NaffitiLaunchPadSign721Factory.sol
  lines:
  - 117
  - 119
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner replaces the stored signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b3dbf54f87073c30cf28e683155f6abeaa7a478'
  fn: SIGNER()(address)
  is: '0x180432e56a3b90cc40402b2ad4b3f16e7251c8a0'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x180432e56a3b90cc40402b2ad4b3f16e7251c8a0'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - what
- id: owner
  call: '0x0b3dbf54f87073c30cf28e683155f6abeaa7a478'
  fn: owner()(address)
  is: '0x0781dbbc881ae8019b2d06ff18122b6c962ad3ef'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x0781dbbc881ae8019b2d06ff18122b6c962ad3ef'
  is: 11
  says: the owner is an account that has sent 11 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: admin-owner
  call: '0xd770efd4f7085d45695cd7c8bcff7697d1aa4abc'
  fn: owner()(address)
  is: '0x0781dbbc881ae8019b2d06ff18122b6c962ad3ef'
  says: the same account owns the proxy admin and can upgrade the factory
  for:
  - notes
- id: children
  nonce: '0x0b3dbf54f87073c30cf28e683155f6abeaa7a478'
  is: 5
  says: the proxy has created four contracts (a contract's nonce starts at 1)
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b3dbf54, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from fixed-signer to rotate-signer-before-migrating: this address is the Naffiti collection
    factory (proxy), which creates a collection only on a ticket signed by a stored signer that its live owner can
    replace with setSigner; ECDSA only. The amended text covers it (the owner rotates). PQ-17, INFORMATIONAL. The
    fixed signer the row described belongs to the four collections this factory deployed (separate addresses, each
    checking its own SIGNER), listed on the task for their own rows. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored SIGNER checked at lines 90-91 is replaced by owner-only setSigner (117-119) on a direct call, and the owner is live (nonce 11): covered, so no unfixed is due"
  claims: "b3609485c5276427fe77563afc496acad76257b0715bb3dbb927b9849ac2a305"
related: []
---

## What happens

This factory creates an NFT collection only for a ticket signed with ECDSA by its stored signer. If the signer's account takes real code, new collections are refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [createCollection](https://etherscan.io/address/0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e#code) recovers the ticket's signer with ECDSA and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0xf6a718ff0e5b122144a70f0a483b8d8d2919f75e#code) lets the owner, a live account, replace the signer.

## Reviewer notes

### Mechanism

The address is a transparent proxy to NaffitiLaunchPadSign721Factory. createCollection (lines 62-110) decodes an AuthTicket, hashes it with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 90) and reverts with InvalidSignature unless it equals the stored SIGNER (line 91). It then requires msg.value of at least the ticket's deployFee and deploys a NaffitiLaunchPadSign721 collection with the ticket's parameters. SIGNER is set in initialize and replaced by setSigner (lines 117-119), onlyOwner, on a direct call with no signature. At block 26,438,999 SIGNER is 0x180432e56a3b90cc40402b2ad4b3f16e7251c8a0, an account with no code, and the owner is 0x0781dbbc881ae8019b2d06ff18122b6c962ad3ef, an account with no code and nonce 11; the same account owns the proxy admin 0xd770efd4f7085d45695cd7c8bcff7697d1aa4abc, so it can also upgrade. Under the amended EIP-8151 the owner rotates the key on a direct call, so nothing is lost for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's fixed signer: this address trusts a stored signer that setSigner replaces (lines 117-119), not a fixed key; the immutable SIGNER of line 32 of NaffitiLaunchPadSign721.sol belongs to the collections this factory deploys, which are separate addresses.
- Ruled out: collections in use: the proxy's nonce is 5, and the four addresses its CREATE nonces 1 to 4 give each answer SIGNER(): 0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3 (0x662e9125…4ec7), 0x9a6d1f9bf2c0d46013a4a9111130c17c5c06b148 (0xc3e30040…e77b), 0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07 (0x00166b9e…dc42), 0x8b811899ce0f5506f3abcb63f1caab23874edd52 (0xd0049235…43f7); each collection's fixed-signer notice is its own row for the reader to add.
- Ruled out: an ERC-1271 path for a signer with code: createCollection has none (lines 90-91), and OpenZeppelin ECDSA.recover calls only the precompile.
- Ruled out: a fixed gas amount or a failure with nobody migrating: ECDSA.recover forwards all gas to the precompile; no replay or trace was available for this row.
- Ruled out: holdings: the proxy holds 0 ETH at the block; withdraw (lines 112-115) sends the deploy fees to the owner. Its token balances were not read, so the card makes no claim about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
