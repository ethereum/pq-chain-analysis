---
id: contract-23a66c75-entry-by-own-signature-only
format: 2
title: Public mint needs the buyer's own ECDSA signature, lost with real code
status: candidate
severity: INFORMATIONAL
justification: A buyer loses the public mint only by moving its own account to real code before minting.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  code: bytecode
  code_url: https://etherscan.io/address/0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a#code
  copies: 3
  family: 616f7ae45b8e58d56a4c0993698d5afa
  admin: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell public-sale buyers to mint before they move their accounts to real code.
evidence_level: bytecode
checks:
- id: recover-caller
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 612183565b6001600160a01b0316336001600160a01b031614
  says: after the recovery routine returns, mintPublic compares the recovered address with the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 602060406080600060015afa
  says: the recovery is a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 7b19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped as an Ethereum signed message
  for:
  - what
- id: origin
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 5b323314610f3a57
  says: mintPublic requires the caller to be the transaction's origin
  for:
  - what
- id: phase4
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 60115460049060ff1681146
  says: mintPublic runs only when the phase byte of slot 17 is 4 (the public phase)
  for:
  - action
  - what
- id: sel
  selector: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  fn: mintPublic(uint256,bytes32,bytes32,uint8,bytes32,bytes32)
  says: the public mint function is in the code
  for:
  - evidence-1
- id: no1271
  bytecode: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  fn: paused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - evidence-2
  - what
- id: slot
  storage: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  slot: '0x11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: slot 17 holds phase 0 and the paused flag
  for:
  - what
- id: minted
  call: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  fn: totalMinted()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - evidence-2
  - what
- id: owner
  call: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  fn: owner()(address)
  is: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-eoa
  nonce: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  min: 122
  says: the owner has sent transactions and is live
  for:
  - what
- id: owner-phase
  call: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  data: '0x7d3e1ee40000000000000000000000000000000000000000000000000000000000000004'
  from: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  is: 0x
  says: the owner can set the public phase (setCurrentPhase(4))
  for:
  - evidence-2
  - what
- id: owner-unpause
  call: '0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a'
  data: '0x57d159c60000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6e6ee71cfcece2b4da61c9fd34c1a101a4976b15'
  is: 0x
  says: the owner can clear the paused flag
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-23a66c75, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to entry-by-own-signature-only (PQ-21): ArcanaHQ mintPublic needs
    a signature recovering to the buyer itself; no stored signer. Dormant: paused, phase 0, live owner can open
    it. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode mintPublic compares recovery with the caller; state stated: paused, phase 0, nothing minted, live owner can reopen"
  claims: "cf3d390a537874a556966acf52d85e74f0f5ddbe38d7ad9e505ddd017b476d18"
related: []
---

## What happens

This NFT's public mint asks the buyer to sign its own order with ECDSA and to send the transaction itself. A buyer whose account takes real code can no longer mint there; an EIP-7702 delegation keeps working. The sale is paused with nothing minted; its owner can reopen it.

## Evidence

- [mintPublic](https://etherscan.io/address/0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a#code) refuses the mint unless the signature recovers to the caller.
- [paused](https://etherscan.io/address/0x23a66c75b1a3b74043d96d0dc251d2d4676ced4a#readContract) is true and nothing is minted; the owner can unpause and open the public phase.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. mintPublic (0x36f1fb1b) requires the phase byte of slot 17 to be 4 and its paused byte to be 0, requires CALLER == ORIGIN, checks that a nonce is unused, requires the given hash to equal keccak256(caller, quantity, nonce), then recovers the eth-signed-message form of that hash through the precompile with all gas forwarded and requires the result to equal CALLER; otherwise it reverts. The price is 0.1 ETH a token. The other mints (two allowlist mints by Merkle proof in phases 1 and 3, and an owner reserve mint) are for other buyers or the owner. setCurrentPhase and the paused setter (0x57d159c6) are owner-only; eth_call from the owner succeeds for both at the block. The owner is an account without code that has sent 122 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: The earlier claim of a stored signer: no stored key is compared; the recovered address must equal the caller (bytes at 0x1003).
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code; the only static calls are the precompile and the operator-filter registry.
- Ruled out: A fixed gas amount: the precompile gets all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A tx.origin gate is not filed on its own: under EIP-8141 an account with code is tx.origin of its own frame transaction; what it loses here is the signature.
- Ruled out: Copies: the family has 3 addresses; this card covers this address only. A sibling code hash 0xa8a4b802... is in the same family and is verified elsewhere; it was not used here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
