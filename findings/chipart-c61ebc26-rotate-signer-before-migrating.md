---
id: chipart-c61ebc26-rotate-signer-before-migrating
format: 2
title: Early-mint signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  name: ChipArt
  code: verified
  code_url: https://etherscan.io/address/0xc61ebc2686a2f3f92ec36e6450e0566728d23cff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33df37c7384bd90f3304578791442391661c8dfc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Have the owner replace any signer key with addSigner and removeSigner before that key's account moves to
  real code.
evidence_level: source
checks:
- id: mint
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: contracts/ChipArt.sol
  line: 109
  has: signers.requireValidSignature(abi.encodePacked(to), sig);
  says: mintEarly requires a valid signature against the stored signer set
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: a signature is valid when its ECDSA-recovered address is in the set; no other path
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: contracts/ChipArt.sol
  line: 88
  has: function addSigner(address signer) external onlyOwner {
  says: addSigner adds a signer and is owner-only
  for:
  - action
  - justification
- id: rm
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: contracts/ChipArt.sol
  line: 95
  has: function removeSigner(address signer) external onlyOwner {
  says: removeSigner removes a signer and is owner-only
  for:
  - action
  - justification
- id: pausedsrc
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  line: 221
  has: ) internal nonReentrant whenNotPaused {
  says: a purchase reverts while the contract is paused
  for:
  - what
- id: soldsrc
  source: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 242
  - 243
  has: n = Math.min(n, maxAvailable - sold);
  says: a purchase reverts once the available items are sold
  for:
  - what
- id: owner
  call: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  fn: owner()(address)
  is: '0x33df37C7384BD90f3304578791442391661c8dfC'
  says: the owner is this address
  for:
  - action
  - justification
- id: paused
  call: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: sold
  call: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  fn: totalSold()(uint256)
  is: '709'
  says: 709 items are sold
  for:
  - what
- id: inv
  storage: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x0000000000000000000000000000000000000000000000000000000000000abe'
  says: the total inventory in the seller config is 2,750
  for:
  - what
- id: setlen
  storage: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000015'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signer set holds three addresses
  for:
  - evidence-2
  - what
- id: s0
  storage: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  slot: '0x55f448fdea98c4d29eb340757ef0a66cd03dbb9538908a6a81d96026b71ec475'
  is: '0x000000000000000000000000bffa5cbc5e13b9c76714ff8b39aceb9d8ed348d9'
  says: signer 0 of the set read
  for:
  - evidence-2
  - what
- id: c0
  code: '0xbffa5cbc5e13b9c76714ff8b39aceb9d8ed348d9'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
- id: n0
  nonce: '0xbffa5cbc5e13b9c76714ff8b39aceb9d8ed348d9'
  is: 0
  says: signer 0 has sent no transaction
  for:
  - evidence-2
- id: s1
  storage: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  slot: '0x55f448fdea98c4d29eb340757ef0a66cd03dbb9538908a6a81d96026b71ec476'
  is: '0x000000000000000000000000d4da6d83a8eb625910223354f20f58aa945e75f8'
  says: signer 1 of the set read
  for:
  - evidence-2
  - what
- id: c1
  code: '0xd4da6d83a8eb625910223354f20f58aa945e75f8'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
- id: n1
  nonce: '0xd4da6d83a8eb625910223354f20f58aa945e75f8'
  is: 0
  says: signer 1 has sent no transaction
  for:
  - evidence-2
- id: s2
  storage: '0xc61ebc2686a2f3f92ec36e6450e0566728d23cff'
  slot: '0x55f448fdea98c4d29eb340757ef0a66cd03dbb9538908a6a81d96026b71ec477'
  is: '0x000000000000000000000000bcc934c0cbb0bf62deaeb72d20e9c62c91c87a6d'
  says: signer 2 of the set read
  for:
  - evidence-2
  - what
- id: c2
  code: '0xbcc934c0cbb0bf62deaeb72d20e9c62c91c87a6d'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
- id: n2
  nonce: '0xbcc934c0cbb0bf62deaeb72d20e9c62c91c87a6d'
  is: 0
  says: signer 2 has sent no transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc61ebc26, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: early minting accepts one of three stored signer keys recovered by ECDSA
    only (no ERC-1271 branch), managed by the owner; not paused and partly sold; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintEarly (ChipArt.sol:109) accepts only ECDSA-recovered signers in the set (SignatureChecker.sol:78); owner-only addSigner/removeSigner; not paused, 709 of 2,750 sold, so live."
  claims: "ca97c4385f82d43baea61235b1305c29797be350e45f33ddcacdfd5e9a47505b"
related: []
---

## What happens

Early minting accepts a signature if its ECDSA signer is one of the three addresses read from the stored signer set. A signer whose account moves to real code stops counting, because no ERC-1271 path asks it. At the block it is not paused and 709 of 2,750 items are sold.

## Evidence

- [mintEarly](https://etherscan.io/address/0xc61ebc2686a2f3f92ec36e6450e0566728d23cff#code) mints only if the ECDSA-recovered signer is in the stored set.
- [The signer set](https://etherscan.io/address/0xc61ebc2686a2f3f92ec36e6450e0566728d23cff#readContract) holds three addresses, none with code or a sent transaction.

## Reviewer notes

### Mechanism

mint and ecdsa: mintEarly recovers the signer with ECDSA and accepts it only if it is in the set. add, rm and owner: addSigner and removeSigner are owner-only, and the owner is read. setlen, s0-s2, c0-c2, n0-n2: the set holds three addresses, with no code and no transactions. paused, pausedsrc, sold, inv, soldsrc: the purchase guards read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: ecdsa shows the only test is ECDSA.recover against the set.
- Ruled out: a signer that already has code or has sent a transaction: c0-c2 and n0-n2 show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
