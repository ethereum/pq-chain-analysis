---
id: mechalandsv1-cf23fcbc-rotate-signer-before-migrating
format: 2
title: MechaLands signed mint rounds fail if the validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the round validator's account takes real code; the owner can replace the validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  name: MechaLandsV1
  code: verified
  code_url: https://etherscan.io/address/0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f#code
  proxy_of: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x023612775effd07f0803017741e35ef009f2f42b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the round validator with setupMintRound from the owner account before the validator's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 862
  - 875
  has: .toEthSignedMessageHash().recover(sig) == signer,
  says: the signed message is recovered with ECDSA and must equal the round's validator, else 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signed-mint
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 257
  - 267
  has: _checkSignature(
  says: mintWithValidation requires a round validator and checks the signature against rounds[roundId].validator
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271old
  selector: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: setter
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 480
  - 485
  has: round.validator = validator;
  says: setupMintRound stores a new validator for a round
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 453
  - 463
  has: ) public onlyOwner {
  says: setupMintRound is owner-only
  for:
  - action
  - evidence-2
- id: owner
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: owner()(address)
  is: '0x023612775effd07f0803017741e35ef009f2f42b'
  says: the owner is 0x0236...f42b
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x023612775effd07f0803017741e35ef009f2f42b'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x023612775effd07f0803017741e35ef009f2f42b'
  is: 2
  says: the owner account has sent 2 transactions
  for:
  - justification
  - what
- id: rotate
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  data: '0x720c325100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006262d1000000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000006f05b59d3b200000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000012b00000000000000000000000000000000000000000000000000000000000000960000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x023612775effd07f0803017741e35ef009f2f42b'
  is: 0x
  says: the owner's setupMintRound replacing round 2's validator with 0x...dead succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  data: '0x720c325100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006262d1000000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000006f05b59d3b200000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000012b00000000000000000000000000000000000000000000000000000000000000960000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from another account reverts
  for:
  - action
  - evidence-2
- id: rounds
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: roundsLength()(uint256)
  is: 3
  says: three mint rounds exist
  for:
  - what
- id: round1
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: rounds(uint256)(bool,uint64,uint64,uint64,address)
  args:
  - 1
  is:
  - false
  - 1
  - 1650305402
  - 900
  - '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  says: round 1 started at 1650305402 for 900 seconds, validator 0x1fbe...c016
  for:
  - what
- id: round2
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: rounds(uint256)(bool,uint64,uint64,uint64,address)
  args:
  - 2
  is:
  - false
  - 1
  - 1650643200
  - 86400
  - '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  says: round 2 started at 1650643200 (2022-04-22) for one day, validator 0x1fbe...c016
  for:
  - what
- id: round3
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: rounds(uint256)(bool,uint64,uint64,uint64,address)
  args:
  - 3
  is:
  - false
  - 1
  - 1650729600
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: round 3 has no validator and no end
  for:
  - what
- id: validator-code
  code: '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  is: empty
  says: the validator account has no code
  for:
  - what
- id: validator-nonce
  nonce: '0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016'
  is: 0
  says: the validator account has sent no transaction
  for:
  - notes
- id: planets
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetsLength()(uint256)
  is: 1
  says: one planet exists
  for:
  - what
- id: sold1
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetTotalMintedByType(uint256,uint256)(uint256)
  args:
  - 1
  - 1
  is: 299
  says: 'planet 1 type 1: 299 minted'
  for:
  - what
- id: supply1
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetSupplyByType(uint256,uint256)(uint256)
  args:
  - 1
  - 1
  is: 299
  says: 'planet 1 type 1: supply 299'
  for:
  - what
- id: sold2
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetTotalMintedByType(uint256,uint256)(uint256)
  args:
  - 1
  - 2
  is: 150
  says: 'planet 1 type 2: 150 minted'
  for:
  - what
- id: supply2
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetSupplyByType(uint256,uint256)(uint256)
  args:
  - 1
  - 2
  is: 150
  says: 'planet 1 type 2: supply 150'
  for:
  - what
- id: sold3
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetTotalMintedByType(uint256,uint256)(uint256)
  args:
  - 1
  - 3
  is: 40
  says: 'planet 1 type 3: 40 minted'
  for:
  - what
- id: supply3
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetSupplyByType(uint256,uint256)(uint256)
  args:
  - 1
  - 3
  is: 40
  says: 'planet 1 type 3: supply 40'
  for:
  - what
- id: sold4
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetTotalMintedByType(uint256,uint256)(uint256)
  args:
  - 1
  - 4
  is: 10
  says: 'planet 1 type 4: 10 minted'
  for:
  - what
- id: supply4
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: planetSupplyByType(uint256,uint256)(uint256)
  args:
  - 1
  - 4
  is: 10
  says: 'planet 1 type 4: supply 10'
  for:
  - what
- id: paused
  call: '0xcf23fcbce77ad4540a1d63a6c3ca178459aa59bc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: supply-setter
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 343
  - 350
  has: planets[planetId].supplyPerType[i + 1] = supplyPerType[i];
  says: setupPlanet (owner-only) can raise a planet's supply
  for:
  - what
- id: airdrop
  source: '0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f'
  file: contracts/ERC721/MechaLandsV1.sol
  lines:
  - 296
  - 301
  has: owner() == msg.sender ||
  says: airdrop lets the owner or a planet distributor mint without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cf23fcbc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x82a75c4f). PQ-17 INFORMATIONAL: MechaLands mintWithValidation requires
    the ECDSA-recovered signer to equal the round validator (line 873), no ERC-1271; the owner (keyless) can replace
    it with setupMintRound. Dormant: rounds ended April 2022 and planet 1''s 499 lands are minted, but the owner
    can reopen. Holds 0 ETH. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "ca5c9e77660643098712728905771e9796d252cc2ef47f82c0b6133a4796bce2"
related: []
---

## What happens

This land NFT lets buyers mint in a round when its validator signs their allowance with ECDSA. If the validator's account takes real code, signed mints fail; an EIP-7702 delegation keeps working. It is dormant: both signed rounds ended in April 2022 and all lands are minted; the owner can open more.

## Evidence

- [mintWithValidation](https://etherscan.io/address/0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f#code) recovers the signer with ECDSA and reverts unless it is the round's validator.
- [setupMintRound](https://etherscan.io/address/0x82a75c4f2d2fee0828d6eef0be78335bfa2d803f#code) lets the owner 0x023612775effd07f0803017741e35ef009f2f42b set a round's validator; others are refused.

## Reviewer notes

### Mechanism

The proxy runs MechaLandsV1 (UUPS). mintWithValidation (lines 249-275) requires rounds[roundId].validator to be non-zero and calls _checkSignature (lines 852-876), which hashes the buyer, expiry, maxMint, land type, round, contract and chain id, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (ecrecover with all gas) and requires the result to equal the validator. No ERC-1271 path exists. Under EIP-8151 a validator account with real code recovers nothing, so every signed mint reverts with 'Invalid signature'. setupMintRound (lines 453-515, onlyOwner) rewrites a round's validator; a simulated call from the owner replacing round 2's validator succeeds at the block. At the block, rounds 1 and 2 (validator 0x1fbeb2608d72629d56680f1ac2b20a52ff1cc016, an account with no code and no sent transaction) ended in April 2022; round 3 has no validator; all 499 lands of planet 1 are minted, so no mint is possible until the owner raises a supply (setupPlanet) and opens a round.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: a signature checked later: the validator's signature is used in the same mint call that checks it.
- Ruled out: a direct path for the same act: the owner or a planet distributor can airdrop lands without a signature, but buyers cannot mint in a validated round without the validator's signature.
- Ruled out: closed for good: no; the owner account is an account without code that has sent transactions, and setupPlanet and setupMintRound can reopen signed minting.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
