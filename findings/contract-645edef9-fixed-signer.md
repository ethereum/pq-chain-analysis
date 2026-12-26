---
id: contract-645edef9-fixed-signer
format: 2
title: KARATE claims need one fixed signer that must stay an EOA
status: candidate
severity: CRITICAL
justification: "If the signing key's account takes real code, claimants' KARATE locks for good: nothing can replace the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x645edef96beef02226e8702609921fe68d2bd09d'
  code: bytecode
  code_url: https://etherscan.io/address/0x645edef96beef02226e8702609921fe68d2bd09d#code
  copies: 30
  family: "0xd0715d48967b4317f397c5753af1da7052f3c8b424878976c1e67af1bcb07653"
  admin: '0x250e2071c82a0a4c28f5aed802e68310f70b5d96'
  upgradeable: "no"
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer an EOA or an EIP-7702 delegation, or settle claims before it takes real code; a new verifier
  cannot draw the pool's KARATE.
evidence_level: bytecode
checks:
- id: code-contract
  code: '0x645edef96beef02226e8702609921fe68d2bd09d'
  is: contract
  bytes: 6782
  says: the address runs 6,782 bytes of contract code
  for:
  - notes
- id: code-signer
  code: '0x34925864a818a1dc895b9268129a77b76e0e4e95'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce-signer
  nonce: '0x34925864a818a1dc895b9268129a77b76e0e4e95'
  is: 63
  says: the signer account has sent transactions
  for:
  - notes
- id: slot7-len
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0x7'
  is: 1
  says: the signer array at slot 7 has one entry
  for:
  - evidence-2
  - what
- id: slot7-elem
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0xa66cc928b5edb82af9bd49922954155ab7b0942694bea4ce44661d9a8736c688'
  is: '0x00000000000000000000000034925864a818a1dc895b9268129a77b76e0e4e95'
  says: the signer array holds 0x34925864a818a1dc895b9268129a77b76e0e4e95
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-getter
  call: '0x645edef96beef02226e8702609921fe68d2bd09d'
  data: '0xf6b119880000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000034925864a818a1dc895b9268129a77b76e0e4e95'
  says: the signer getter returns 0x34925864a818a1dc895b9268129a77b76e0e4e95
  for:
  - evidence-2
  - what
- id: claim-selector
  selector: '0x645edef96beef02226e8702609921fe68d2bd09d'
  fn: claim(address,uint256[],uint64[],uint256[],(uint8,bytes32,bytes32)[])
  says: the code has the claim function
  for:
  - evidence-1
  - what
- id: no-setter
  selector: '0x645edef96beef02226e8702609921fe68d2bd09d'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - what
- id: helper-address
  bytecode: '0x645edef96beef02226e8702609921fe68d2bd09d'
  has: 73fa34742085f577432caa712ae0a29bda56720a5a
  says: the claim code embeds helper 0xfa34742085f577432caa712ae0a29bda56720a5a
  for:
  - evidence-1
  - what
- id: helper-prefix
  bytecode: '0xfa34742085f577432caa712ae0a29bda56720a5a'
  has: 0ca2ba3432b932bab69029b4b3b732b21026b2b9b9b0b3b29d051999
  says: the helper builds the Ethereum signed-message prefix
  for:
  - what
- id: helper-recover
  call: '0xfa34742085f577432caa712ae0a29bda56720a5a'
  data: '0xf72a46da000000000000000000000000000000000000000000000000000000000000001c04b637a646cabe5fa607e57c0169d6d3534a116fd0c90ddad269a154766521a25a68398dc1761f09e309d6604346a3a8e83e2581fc0acf9de90b30cc5599d0251111111111111111111111111111111111111111111111111111111111111111'
  is: '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  says: the helper recovers the signer address from (v,r,s,hash) with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: claim-reverts
  call: '0x645edef96beef02226e8702609921fe68d2bd09d'
  data: '0x53b5ef2a000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: SMDNE
  says: the claim function reaches its signature check and reverts when no signature matches
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token-symbol
  call: '0x80008bcd713c38af90a9930288d446bc3bd2e684'
  fn: symbol()(string)
  is: KARATE
  says: the token at slot 1 is KARATE
  for:
  - evidence-3
  - what
- id: slot-token
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0x1'
  is: '0x00000000000000000000000080008bcd713c38af90a9930288d446bc3bd2e684'
  says: slot 1 holds the KARATE token
  for:
  - what
- id: slot-treasury
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0x4'
  is: '0x00000000000000000000000068936709c8f2907cc267243d6dd0e7c314cf17ad'
  says: slot 4 holds the treasury
  for:
  - evidence-3
  - what
- id: treasury-bal
  call: '0x80008bcd713c38af90a9930288d446bc3bd2e684'
  fn: balanceOf(address)(uint256)
  args:
  - '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  is: 72173607937538746663712820
  says: the treasury holds 72,173,607.9375 KARATE
  for:
  - evidence-3
  - what
- id: allowance
  call: '0x80008bcd713c38af90a9930288d446bc3bd2e684'
  fn: allowance(address,address)(uint256)
  args:
  - '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  - '0x645edef96beef02226e8702609921fe68d2bd09d'
  is: 72173607937538746663712820
  says: the treasury approved all its KARATE to this contract
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot10-len
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0xa'
  is: 16
  says: the claim amounts array at slot 10 is initialized with 16 entries
  for:
  - notes
- id: slot12-flag
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0xc'
  is: 0
  says: the hub-only finalize flag at slot 12 is zero
  for:
  - notes
- id: slot2-hub
  storage: '0x645edef96beef02226e8702609921fe68d2bd09d'
  slot: '0x2'
  is: '0x000000000000000000000000f78469865d633453a0aa615c2e06b8924fc6f42b'
  says: slot 2 holds the hub contract
  for:
  - notes
- id: allowance-hub
  call: '0x80008bcd713c38af90a9930288d446bc3bd2e684'
  fn: allowance(address,address)(uint256)
  args:
  - '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  - '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  is: 0
  says: the pool approved no KARATE to the hub
  for:
  - action
  - justification
- id: allowance-dao
  call: '0x80008bcd713c38af90a9930288d446bc3bd2e684'
  fn: allowance(address,address)(uint256)
  args:
  - '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  - '0xe65b1f78586b7fe62b85f910f1246c55588b3edd'
  is: 0
  says: the pool approved no KARATE to the active DAO contract
  for:
  - action
  - justification
- id: pool-slot0
  storage: '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  slot: '0x0'
  is: '0x000000000000000000000080008bcd713c38af90a9930288d446bc3bd2e68401'
  says: the pool's slot 0 packs the KARATE address with its one-time approval flag set
  for:
  - action
  - justification
- id: pool-approve-reverts
  call: '0x68936709c8f2907cc267243d6dd0e7c314cf17ad'
  data: '0x8730907d0000000000000000000000002222222222222222222222222222222222222222'
  from: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  reverts_with: Allowance already set
  says: the pool's one-time approval call from the hub reverts
  for:
  - action
  - justification
- id: finalize-reverts
  call: '0x645edef96beef02226e8702609921fe68d2bd09d'
  data: '0xf1bfb135000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  reverts_with: 'ERC20: insufficient allowance'
  says: the hub-only finalize call reverts for insufficient allowance
  for:
  - action
  - justification
- id: no-upgradeto
  selector: '0x645edef96beef02226e8702609921fe68d2bd09d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x645edef96beef02226e8702609921fe68d2bd09d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-645edef9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the replacement claim verifier cannot draw the treasury''s 72,173,607.9375 KARATE: the
    pool''s one-time approval 0x8730907d reverts ''Allowance already set'' from the hub, the hub-only finalize 0xf1bfb135
    reverts ''ERC20: insufficient allowance'' trying to move 86M, and no other address has allowance; the card should
    say to keep the signer as an EOA or a 7702 delegation, or settle claims before migration.; impact: should be
    funds-locked, not liveness, because the pool''s 72,173,607.9375 KARATE  (the card was edited after this answer)'
- who: reader-174, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KARATE claim verifier: claim (0x53b5ef2a) requires the claimant''s ECDSA signature and one from the
    fixed signer array at slot 7 (one EOA, 0x34925864…4e95, no code, no setter); the claimant sends the transaction
    and cannot make the signer vouch (unfixed third-party, INFORMATIONAL as a migration notice). Corrected after
    the refuter disagreed: impact is funds-locked, not liveness, because the treasury''s 72,173,607.9375 KARATE
    cannot be moved once claims revert — the treasury''s only function is the one-time approval 0x8730907d (reverts
    Allowance already set), the hub-only finalize 0xf1bfb135 reverts ERC20: insufficient allowance, and the treasury
    approved nothing to the hub or the DAO; action is to keep the signer an EOA or a 7702 delegation or settle claims
    before it takes real code, since a replacement verifier cannot draw the pool''s KARATE. Added checks pool-slot0,
    pool-approve-reverts, finalize-reverts, allowance-hub, allowance-dao; what-3, justification and mechanism updated
    to say the treasury''s KARATE is locked.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the fixed signer in slot 7 (no code, no setter) and the claimant's own signature; the claimant sends the transaction and cannot make the signer vouch (third-party), and the treasury's 72.17M KARATE is locked once claims revert."
  claims: "eedf1ced16d860e5d2c428d223cf811da1a9d90afeee1a88895d254aae6e2b60"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: claimants lose, and nothing replaces the key or the code. The checks were re-read at the card's block."
  claims: "3f2f8b8cb20f46a3d1415e1bb0a6c6f256a9e7d8615bd5ead2c57a83c4b7a8a8"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: claimants' 72M KARATE locks for good; slot 7 holds a fixed signer with no setter and no upgrade; checks re-ran at the block."
  claims: "3f2f8b8cb20f46a3d1415e1bb0a6c6f256a9e7d8615bd5ead2c57a83c4b7a8a8"
related: []
---

## What happens

This contract pays KARATE claims from a treasury after a claimant and a listed signer sign. Slot 7 holds one signer, 0x34925864...4e95, with no code and no setter. When that account takes real code, EIP-8151 stops its signatures and claims revert, locking the treasury's 72,173,607.9375 KARATE.

## Evidence

- The [claim function](https://etherscan.io/address/0x645edef96beef02226e8702609921fe68d2bd09d#code) recovers signatures through helper 0xfa34...; a call with empty arrays reverts SMDNE.
- Slot 7's signer [0x34925864...4e95](https://etherscan.io/address/0x34925864a818a1dc895b9268129a77b76e0e4e95) has no code at the block.
- The treasury [0x6893...17ad](https://etherscan.io/address/0x68936709c8f2907cc267243d6dd0e7c314cf17ad) holds 72,173,607.9375 KARATE and has approved it all to this contract.

## Reviewer notes

### Mechanism

Runtime code has 18 selectors. claim (0x53b5ef2a) requires the initialized array at slot 10 (length 16), rejects a claimant in the mapping at slot 16 or in the signer array (the loop over slot 7), builds the claim hash, and for each signature DELEGATECALLs 0xfa34742085f577432caa712ae0a29bda56720a5a with selector 0xf72a46da, which prefixes the hash with the Ethereum signed-message header and calls ecrecover. A recovery equal to the claimant argument sets the claimant flag; one in the slot-7 loop sets the signer flag; both are required or the call reverts SMDNE. It calls transferFrom on the token at slot 1 from the treasury at slot 4 and records the claimant in slot 16. Slot 7 is a length-1 array holding 0x34925864a818a1dc895b9268129a77b76e0e4e95; the runtime code only reads it (the constructor set it), no upgrade selector exists, and the owner functions are only transferOwnership and renounceOwnership. Slot 12 (hub-only finalize flag) is 0; slot 10 is initialized, so the claim path is live. The treasury holds 72,173,607.9375 KARATE, approved to this contract; its one function, 0x8730907d, reverts Allowance already set, the hub-only finalize 0xf1bfb135 reverts ERC20: insufficient allowance, and it approved nothing to the hub or the DAO, so a replacement verifier cannot draw it.

### Checks

- Ruled out: No ERC-1271 branch: the only recovery helper applies the signed-message prefix and calls ecrecover (precompile 1); an account with real code recovers nothing and no code asks the account itself.
- Ruled out: No alternative signer: slot 7 length is 1 and its element is 0x34925864a818a1dc895b9268129a77b76e0e4e95; the complete selector set has no setter for slot 7. 0x5fd2c9f4 (hub-only, only while slot 10 is empty) writes the array at slot 10; 0xf1bfb135 (hub-only) writes slot 6 and moves tokens to the hub. Neither replaces slot 7.
- Ruled out: Path is live: slot 10 length is 16, slot 12 is zero, claim with empty arrays reaches the signature check and reverts SMDNE, and the treasury balance and allowance to this contract are both 72,173,607.9375 KARATE.
- Ruled out: Amended EIP-8151 does not cover it: the claimant sends the transaction and submits the signer's signature, so the signer's account cannot vouch first; the signer key is fixed and the claimants lose (unfixed: third-party).
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151; only real code breaks the signer signature.
- Ruled out: No replacement verifier can draw the treasury's KARATE: its one-time approval reverts Allowance already set, the hub-only finalize reverts ERC20: insufficient allowance, and the treasury approved nothing to the hub or the DAO (pool-slot0, pool-approve-reverts, finalize-reverts, allowance-hub, allowance-dao).

### History

- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25).
