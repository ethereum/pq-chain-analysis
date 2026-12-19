---
id: charmorigins-71855521-rotate-signer-before-migrating
format: 2
title: Charm Origins presale mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7185552126ab42b0606952670218373db4fe116d'
  name: CharmOrigins
  code: verified
  code_url: https://etherscan.io/address/0x7185552126ab42b0606952670218373db4fe116d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b2b1217c0f7a7e7d73fb086de2b11d2740400c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer key's account takes real
  code.
evidence_level: source
checks:
- id: cmp
  source: '0x7185552126ab42b0606952670218373db4fe116d'
  file: CharmOrigins.sol
  lines:
  - 323
  - 325
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the presale check compares the stored signer with the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: mintreq
  source: '0x7185552126ab42b0606952670218373db4fe116d'
  file: CharmOrigins.sol
  lines:
  - 366
  - 369
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signature check before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x7185552126ab42b0606952670218373db4fe116d'
  file: CharmOrigins.sol
  lines:
  - 307
  - 313
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress, owner-only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-call
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: setPresaleSignerAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x4b2b1217c0f7a7e7d73fb086de2b11d2740400c9'
  is: []
  says: the owner's call to replace the signer succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: setPresaleSignerAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x1303304b29d8c67af931579af4ae04d3ef259f43'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot replace the signer
  for:
  - notes
- id: owner
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: owner()(address)
  is: '0x4b2b1217c0f7a7e7d73fb086de2b11d2740400c9'
  says: the owner who can replace the signer
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4b2b1217c0f7a7e7d73fb086de2b11d2740400c9'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: signer
  storage: '0x7185552126ab42b0606952670218373db4fe116d'
  slot: 14
  is: '0x0000000000000000000000008c92d6d446ef1d82b740ee68f4940589ee62dd78'
  says: the stored presale signer is set
  for:
  - what
- id: signer-code
  code: '0x8c92d6d446ef1d82b740ee68f4940589ee62dd78'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: presale
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: isPresaleActive()(bool)
  is: true
  says: the presale is open at the block
  for:
  - what
- id: unpaused
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: supply
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: totalSupply()(uint256)
  is: 1
  says: one token is minted at the block
  for:
  - evidence-2
- id: max
  call: '0x7185552126ab42b0606952670218373db4fe116d'
  fn: MAX_SUPPLY()(uint256)
  is: 9639
  says: the maximum supply is 9,639
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-71855521, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Charm Origins presaleMint requires an ECDSA signature from
    one stored signer; the owner (keyless, 6 txs) can setPresaleSignerAddress first, shown by a call at the block.
    Presale open, not paused. whose empty (0 ETH); who holds the key is not established. The refuter agrees; no
    correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "b646345e7904e5d34a5258a2653e23158ded6aa06c944420e55c5a7e4a95718e"
related: []
---

## What happens

Charm Origins sells NFTs in a presale that is open at this block; each presale mint needs an ECDSA signature from one stored signer key. If that key's account takes real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x7185552126ab42b0606952670218373db4fe116d#code) mints only when the signature recovers to the stored presale signer.
- The [owner](https://etherscan.io/address/0x4b2b1217c0f7a7e7d73fb086de2b11d2740400c9) can replace the signer with setPresaleSignerAddress; 1 of 9,639 tokens is minted.

## Reviewer notes

### Mechanism

presaleMint (lines 331-378) requires isPresaleActive, checks limits and payment, requires messageHash to equal keccak256(abi.encode(msg.sender, maximumAllowedMints)), then verifySignerAddress (lines 318-326) compares presaleSignerAddress (storage slot 14) with the ECDSA recovery of the eth-signed message hash. Under EIP-8151 a signer account with real code recovers nothing, so the check fails and the mint reverts. setPresaleSignerAddress (lines 307-313, onlyOwner) replaces the key with any non-zero address; an eth_call from the owner at the block succeeds and one from another address reverts with the Ownable reason. At the block the presale is active, the contract is not paused, totalSupply is 1 of 9,639, and the stored signer 0x8c92d6d446ef1d82b740ee68f4940589ee62dd78 has no code and nonce 0. The owner 0x4b2b...00c9 is an account without code with nonce 6. Who holds the signer key (the launchpad or the collection's team) is not established; the setter belongs to the owner either way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignerAddress only compares the ECDSA recovery with the stored address (lines 318-326).
- Ruled out: the key being unset or already a contract: slot 14 holds 0x8c92...dd78, which has no code and nonce 0 at the block.
- Ruled out: a closed path: isPresaleActive is true and paused() is false at the block, and the owner can toggle the presale.
- Ruled out: a direct path for users: gift (lines 233-249) lets only the owner mint without a signature; freeClaim needs no signature but is inactive at the block.
- Ruled out: a fixed gas amount: the recovery goes through the library, with all gas forwarded; no replay exists for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
