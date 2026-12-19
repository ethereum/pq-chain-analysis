---
id: openpromptsminter-7c2eeb53-rotate-signer-before-migrating
format: 2
title: Open Prompts mint stops if its owner's key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  name: OpenPromptsMinter
  code: verified
  code_url: https://etherscan.io/address/0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9#code
  copies: 1
  admin: '0xa11a388d9bc3147966ff6f2455ea642c15fd5b46'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key before moving the owner account to real code, or minting by buyers stops.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  file: OpenPromptsMinter.sol
  lines:
  - 2242
  - 2249
  has: ) != owner()
  says: mint reverts unless the mint proof recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  file: OpenPromptsMinter.sol
  lines:
  - 95
  - 98
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
  - justification
- id: owner
  code: '0xa11a388d9bc3147966ff6f2455ea642c15fd5b46'
  is: empty
  says: the owner is an account without code at the block
  for:
  - action
  - what
- id: owner-is
  call: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  fn: owner()(address)
  is: '0xa11a388d9bc3147966ff6f2455ea642c15fd5b46'
  says: the owner at the block
  for:
  - action
  - what
- id: state
  call: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  fn: MINT_STATE()(uint8)
  is: '2'
  says: the mint state is PUBLIC
  for:
  - what
- id: minter
  call: '0x0000001a7f12a5fc1367a9789a477c575dafa9ba'
  fn: mint(address,uint256,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - false
  from: '0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9'
  is: ''
  says: the NFT contract still accepts mints from this minter
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c2eeb53-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/what happens: must state the contract is dormant (0 calls in 90 days, last mints 2023,
    85 of 4884 minted) per the dormant-notice rule; header: upgradeable should be ''no'' (immutable code, no proxy)
    instead of not established'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenPrompts minter: buyers mint only with a pass signed by the owner, a key account that can
    hand ownership to a new key with transferOwnership. Re-rated from LOW to INFORMATIONAL PQ-17 (migration notice).
    The refuter agreed with every part of the card; it asked that the card call the contract dormant (declined:
    no check at the card''s block backs dormancy without a wide log read) and that upgradeable read ''no'' (left
    as the tool read it, not established: no check shows there is no upgrade path).'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint requires an ECDSA pass recovering to owner() (checked lines 2242-2249), owner is code-less with transferOwnership available, PQ-17 INFORMATIONAL fits; dormancy is not grounds against filing under the rules."
  claims: "e2175895b99b294fac1c174f76e3576bdb0b07149e7493a4ee5efead4b309c38"
related: []
---

## What happens

Buyers mint Open Prompts NFTs only with a mint pass signed by the owner's key, checked with ECDSA. The sale is open to the public. If the owner's account takes real code, its passes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x7c2eeb5370094b6a60102f34d37c411c4a62e6d9#code) requires a signature that recovers to owner().

## Reviewer notes

### Mechanism

mint (lines 2232-2256) hashes the caller and whitelist flag, recovers the signer with ECDSA.recover over the eth-signed hash, and reverts InvalidMintProof unless it equals owner(). It then forwards to the NFT contract's mint, which this address may call as a minter. The owner can replace itself with transferOwnership (lines 95-98). The owner at the block is an account without code. mintToWallet lets the owner mint directly to any address, but buyers have no direct path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: mint compares the recovered address only (line 2246).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin with all gas (line 684).
- Ruled out: a closed sale: MINT_STATE is 2 (public) at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
