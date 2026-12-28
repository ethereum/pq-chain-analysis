---
id: contract-786163ad-honk-placement-proof
format: 2
title: Tall Grass's landscape places entities on quantum-forgeable Honk proofs
status: confirmed
severity: MEDIUM
justification: "Forged proofs and orders could place the remaining entities; the owner can name an order signer with another check."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x786163ade83bf2bd14d096f6a529aa1853e15ee1"
  name: Landscape
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x786163ade83bf2bd14d096f6a529aa1853e15ee1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xfffbf521b5b7cf1a37b1dd5bdf16dae31f423fff"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name a contract that checks post-quantum signatures as order signer, and hand it ownership too."
evidence_level: source
checks:
- id: v1
  bytecode: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  has: e0a8d53f09f329df99a206ca929118d857ce3bdf
  says: 'the landscape''s code embeds the Honk claim verifier 0xe0a8d53f as a constant'
  for:
  - what
  - evidence-1
  - justification
- id: v2
  bytecode: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  has: b2db78e5b03e254712d80c62e165fea3cac9029f
  says: 'the landscape''s code embeds a second Honk verifier, 0xb2db78e5, as a constant'
  for:
  - notes
- id: invalid
  selector: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  fn: InvalidProof()
  says: 'the landscape''s code has an InvalidProof error'
  for:
  - what
- id: pairing
  source: '0xe0a8d53f09f329df99a206ca929118d857ce3bdf'
  file: src/verifiers/ClaimVerifier.sol
  line: 1863
  has: '(bool success, bytes memory result) = address(0x08).staticcall(input);'
  says: 'the claim verifier ends in the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: landscape
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'landscape()(address)'
  is: '0x786163aDe83bF2bd14d096F6a529AA1853e15ee1'
  says: 'the Tall Grass entities contract names this landscape as the only one allowed to place entities'
  for:
  - what
  - evidence-2
- id: place
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/Entities.sol
  line: 133
  has: 'function place(uint256 number, address to) external onlyLandscape {'
  says: 'placing an entity is open to the landscape only'
  for:
  - what
  - evidence-2
- id: mint
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/Entities.sol
  line: 140
  has: '_mint(recipient, number);'
  says: 'placing mints the entity''s token'
  for:
  - what
  - evidence-2
- id: publicclaim
  tx: '0xee12f6bb9595bcf803bd4a88b5a349ec892a4c32bf7672fc490d772d2b8d2778'
  to: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  ok: true
  says: 'a placement call (selector 0xb24d40bf) from an account other than the owner succeeded'
  for:
  - evidence-3
  - what
- id: minted
  logs: '0x813492045b2ace94219ff67744da02aea02671cc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26558611
  to: 26558611
  count: 1
  says: 'in that block the entities contract minted one token'
  for:
  - evidence-3
- id: edition
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'editionSize()(uint256)'
  is: '110'
  says: 'the edition has 110 entities'
  for:
  - justification
  - notes
- id: placed
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'totalPlaced()(uint256)'
  is: '12'
  says: '12 entities have been placed so far'
  for:
  - justification
  - notes
- id: noproxy
  storage: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the landscape has no EIP-1967 implementation: it is not a proxy'
  for:
  - justification
  - action
- id: verifier-getter
  call: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  fn: 'verifier()(address)'
  is: '0xe0a8d53f09f329df99a206ca929118d857ce3bdf'
  says: 'a getter returns the same Honk claim verifier embedded in the code'
  for:
  - what
  - justification
  - notes
- id: nosetter
  selector: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  fn: setVerifier(address)
  absent: true
  says: 'no setVerifier(address) exists; the eleven probed setter names all miss'
  for:
  - justification
  - notes
- id: owner-live
  call: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  fn: 'owner()(address)'
  is: '0xfffbf521b5b7cf1a37b1dd5bdf16dae31f423fff'
  says: 'the owner functions exist and return this owner at this block'
  for:
  - notes
- id: owner-nonce
  nonce: '0xfffbf521b5b7cf1a37b1dd5bdf16dae31f423fff'
  is: 20
  says: 'the owner key is live (20 transactions sent)'
  for:
  - notes
- id: once
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/EntitiesAdmin.sol
  line: 77
  has: 'if (landscape != address(0)) revert LandscapeAlreadySet();'
  says: 'the entities contract''s landscape can be set only once'
  for:
  - action
  - justification
- id: verifier-immutable
  source: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  file: src/LandscapeAdmin.sol
  lines: [46, 47]
  has: 'IVerifier public immutable verifier;'
  says: 'the source makes both proof verifiers constructor immutables'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claim-ordersig
  source: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  file: src/Landscape.sol
  line: 198
  has: 'isValidSignatureNowCalldata(orderSigner, digest, orderSig)'
  says: 'a claim also needs an order signature from the orderSigner key, itself a pre-quantum secp256k1 check'
  for:
  - notes
- id: claim-verify
  source: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  file: src/Landscape.sol
  line: 203
  has: '_verify(verifier, proof, publicInputs(binding, number, walkCommitment, epoch, address(0), image))'
  says: 'the claim gate is this Honk proof check against the fixed public inputs'
  for:
  - what
- id: claim-place
  source: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  file: src/Landscape.sol
  line: 219
  has: 'entities.place(number, to);'
  says: 'a passing claim places the entity through the entities contract'
  for:
  - what
- id: "signer-setter"
  source: "0x786163ade83bf2bd14d096f6a529aa1853e15ee1"
  file: "src/LandscapeAdmin.sol"
  line: 82
  has: "function setOrderSigner(address _orderSigner) external onlyOwner {"
  says: "the owner sets the order signer"
  for: [justification, action, notes]
- id: "route-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d21aca94f4b56e08ba04dee55880c3505cb1fa80/owner-set-signers/README.md"
  says: "the record of the fork run: with a contract as order signer, a forged proof without its approval is refused"
  for: [justification, action, what, notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-verify and verifier-immutable show the Honk gate is an immutable BN254 proof check; landscape, place and mint tie it to minting; no other finding covers this address."
  claims: "2b0cc9f0b643fa7fe343f17c4ede5e80b354f94a423ccba83aa87a8f43d9e118"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Landscape.sol makes both verifiers immutables, claim verifies the Honk proof and places via entities, the placement tx succeeded, and 12 of 110 are placed."
  claims: "2b0cc9f0b643fa7fe343f17c4ede5e80b354f94a423ccba83aa87a8f43d9e118"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is the only caller of entities.place and always asks orderSigner; the owner can set a contract there (ERC-1271), and the fork run refuses a forged proof without its approval."
  claims: "419e6819cff6b66137424cd6383688eaf7b9714460cdb05bd80738528af982d2"
related: []
---

## What happens

This landscape places the Tall Grass edition: a claim with an order signature and a Honk proof over BN254 mints an entity, and anyone may submit. Both verifiers are constructor immutables. With the setup's secret and the order key, a quantum computer places the edition's remaining entities.

## Evidence

- [The landscape's source](https://etherscan.io/address/0x786163ade83bf2bd14d096f6a529aa1853e15ee1#code) makes both Honk verifiers constructor immutables; the [claim verifier](https://etherscan.io/address/0xe0a8d53f09f329df99a206ca929118d857ce3bdf#code) ends in a BN254 pairing.
- [The entities contract](https://etherscan.io/address/0x813492045b2ace94219ff67744da02aea02671cc#code) lets only this landscape place, and placing mints the entity.
- [A placement](https://etherscan.io/tx/0xee12f6bb9595bcf803bd4a88b5a349ec892a4c32bf7672fc490d772d2b8d2778) sent by an account other than the owner succeeded and minted an entity.

## Reviewer notes

### Mechanism

`claim(...)` (Landscape.sol 176) is open to anyone: it requires an unused orderId, an EIP-712 order signature from `orderSigner` (line 198, a secp256k1 key the owner can replace, Landscape.sol 82), the epoch equal to the current 7,200-block day, and a Honk proof (line 203) bound to the map commitment and the day's block hash. A passing claim calls `entities.place(number, to)` (line 219), which mints. Both proof verifiers are constructor immutables (LandscapeAdmin.sol 46-47, assigned at 70-71), so the proof check cannot be swapped. With the trapdoor, a forged proof passes the same check, so the 98 entities not yet placed (of 110) could be placed by whoever forges; the order signature falls to the same attacker.

Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26). The proof check is fixed, but every claim also needs an order approved by orderSigner, and the owner sets that with one call (LandscapeAdmin.sol 82). SignatureCheckerLib asks a contract signer through ERC-1271, so the owner can name a new contract with a post-quantum check; a forged proof alone then places nothing. The owner is a plain account, so ownership has to move behind such a check too, before its key can be forged.

### Checks

- Header facts: this address at block 26,590,000; the source is now verified on Sourcify, published after creation; owner 0xfffbf521 (confirmed by the owner call at this block).
- The verifiers: constructor immutables in the source; a getter returns the claim verifier's address, matching the embedded constant; the probed setter names all miss.
- The owner key changed between blocks 26,570,000 and 26,580,000; its functions are live (nonce 20). It can replace the order signer, not a verifier.
- Fork run at the block, with the proof verifier made to answer true as it would for a forged proof: an approved order placed an entity; an order forged with the old key and a copied approval on another order were refused.
- The verifiers were not filed separately: this landscape is their only caller (the record-walk paths verify but do not place).
- The entities contract's own cartridge claims use device ECDSA keys, a separate pattern not judged here.

### History

- 2026-12-09: created at block 26,543,196 (task #465); CRITICAL by rule 4, nobody shown able to change the check.
- 2026-12-09: filled `value.whose` as operator: the edition's remaining supply is the project's.
- 2026-12-09: the source was published on Sourcify and the card re-based on it: a forged proof passes the same check, bounded by the edition, and both verifiers are constructor immutables. Severity unchanged.
- 2026-12-09: confirmed for #670 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
- 2026-12-27: CRITICAL to MEDIUM at step 3 (#5890): the order signer had not been counted; the owner can make it a contract with another check, and a fork run shows forged proofs then place nothing.
