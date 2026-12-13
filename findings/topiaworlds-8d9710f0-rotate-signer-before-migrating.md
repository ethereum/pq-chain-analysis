---
id: topiaworlds-8d9710f0-rotate-signer-before-migrating
format: 2
title: TOPIA Worlds updates stop if the approver key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approver account takes real code; the owner can replace the approver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  name: TopiaWorlds
  code: verified
  code_url: https://etherscan.io/address/0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d#code
  copies: 1
  admin: '0x156fb9db6cb952daaebbf080974022271988868f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1117
impact: liveness
action: Call setUpdateApprover with a new key before the update approver's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  file: contracts/TopiaWorlds.sol
  lines:
  - 74
  - 89
  has: .recover(_updateApproverSignature) == Storage.layout().updateApprover,
  says: updateWorld accepts an update only when the recovered signer equals the stored update approver
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  file: contracts/TopiaWorlds.sol
  lines:
  - 70
  - 72
  has: function setUpdateApprover(address _updateApprover) external onlyOwner checkForUpgrade {
  says: the owner replaces the update approver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  fn: owner()(address)
  is: '0x156fb9db6cb952daaebbf080974022271988868f'
  says: the owner that can call setUpdateApprover is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x156fb9db6cb952daaebbf080974022271988868f'
  is: 93
  says: the owner account has sent 93 transactions
  for:
  - notes
- id: approver
  storage: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  slot: '0x96218ffdf06c03fc57a839d61af656b0f42e5ec22de146d7d0192788fcf1c331'
  is: '0x000000000000000000000000dcc53fafa356bf784e6a3f153431b5caebc633f6'
  says: the stored update approver (slot keccak256('gg.topia.worlds.NFT') + 3) is 0xdcc5...33f6
  for:
  - what
- id: approver-code
  code: '0xdcc53fafa356bf784e6a3f153431b5caebc633f6'
  is: empty
  says: the approver account has no code at the block
  for:
  - notes
- id: approver-nonce
  nonce: '0xdcc53fafa356bf784e6a3f153431b5caebc633f6'
  is: 3
  says: the approver account has sent transactions
  for:
  - notes
- id: no-route-update
  storage: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  slot: '0x6e86070d64165d478bdfb8a85d9417748dd48560a9dda5602f69f170f47837ad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no upgrade route is set for updateWorld (0x9ce0a76a)
  for:
  - notes
- id: no-route-setter
  storage: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  slot: '0x854c9ba1ee8817b0322344bfc0e5b4e61447cdd0f66750f80470195a929505f6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no upgrade route is set for setUpdateApprover (0x8ec01668)
  for:
  - notes
- id: holder
  call: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xc993fc196b1654e206bb046e8196ca94ee195f36'
  says: token 1 is held by an account other than the contract's owner
  for:
  - whose
- id: holder-eoa
  call: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x156fb9db6cb952daaebbf080974022271988868f'
  is: 0
  says: the contract's owner holds no token; the tokens belong to users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d9710f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TOPIA Worlds: updateWorld needs an ECDSA signature by the stored update approver (EOA); the live
    owner can setUpdateApprover. PQ-17 INFORMATIONAL (was LOW). Refuter agreed; it notes the owner-only setUpgrade
    routing could make upgradeable yes, a scaffold field left as read.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: updateWorld recovers with OZ ECDSA and requires the stored update approver, no 1271; the live owner can setUpdateApprover. Upgradeable left not established by the scaffold (owner-only setUpgrade routing exists; noted, not changed). PQ-17 INFORMATIONAL fits."
  claims: "7fe55533b9e90296d075282708b2dc2f8c7adc468bd08409b55525469e51ab5e"
related: []
---

## What happens

Holders of a TOPIA Worlds token change its world data with updateWorld, which needs an ECDSA signature from the stored update approver. If the approver's account takes real code, every update is refused until the owner sets a new approver; an EIP-7702 delegation keeps working.

## Evidence

- [updateWorld](https://etherscan.io/address/0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d#code) recovers the signature and requires it to equal the stored update approver.
- [setUpdateApprover](https://etherscan.io/address/0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d#code) lets the owner replace that approver.

## Reviewer notes

### Mechanism

updateWorld (TopiaWorlds.sol, lines 74-95) requires the caller to own the token, an unused nonce, and that the ECDSA recovery of the signed hash of token id, IPFS hash, nonce and caller equals Storage.updateApprover; it then stores the IPFS hash. setUpdateApprover (lines 70-72) is onlyOwner. Both carry checkForUpgrade: the owner can route any selector to another contract with setUpgrade (Upgradeable.sol); at the block no route is set for updateWorld or setUpdateApprover. At the block the approver 0xdcc5...33f6 is an account without code (nonce 3) and the owner 0x156f...868f is an account without code (nonce 93).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an approver with code: updateWorld compares only the recovered address (lines 77-89).
- Ruled out: a direct path: no other function sets an existing token's IPFS hash; resetWorld only clears it, and airdropDevelopedWorld mints new tokens.
- Ruled out: an upgrade route already replacing updateWorld or setUpdateApprover: the upgrades mapping is empty for both selectors at the block.
- Ruled out: an unset or contract approver: the stored approver is an account without code that has sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
