---
id: puppy-e974e47a-rotate-signer-before-migrating
format: 2
title: Puppy breeding by signature stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed breeding is off. If the owner turns it on, an owner with real code breaks it; ownership can
  be handed over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  name: Puppy
  code: verified
  code_url: https://etherscan.io/address/0xe974e47ac674f0326975ff4d091eccbc14e92b83#code
  copies: 2
  family: 7106efc60e15a024981170f39254f66c
  upgradeable: 'no'
  admin: '0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership with transferOwnership to an account without real code before the owner's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Puppy.sol
  line: 143
  has: address signatory = ecrecover(digest, v, r, s);
  says: breedPuppyByDoggo recovers the signer of the breed terms with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Puppy.sol
  line: 145
  has: 'require(signatory == owner(), "Puppy::breedPuppyByDoggo: invalid signature");'
  says: the recovered address must be the contract's owner
  for:
  - evidence-1
  - justification
  - what
- id: doggo
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Puppy.sol
  line: 134
  has: msg.sender == doggoOwner
  says: the caller of the signed breed is the doggo owner
  for:
  - what
- id: guard
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Puppy.sol
  line: 133
  has: require(breedByDoggoIsActive, "Breed is not enable by doggo.");
  says: breedPuppyByDoggo reverts unless signed breeding is on
  for:
  - what
- id: guard-state
  call: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  fn: breedByDoggoIsActive()(bool)
  is: false
  says: signed breeding is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: mint-state
  call: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  fn: mintIsActive()(bool)
  is: true
  says: minting is on at the block
  for:
  - what
- id: guard-setter
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Puppy.sol
  lines:
  - 241
  - 242
  has: function setBreedMode(bool _breedByDoggoIsActive) external onlyOwner {
  says: the owner can turn signed breeding on with setBreedMode
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  file: contracts/Ownable.sol
  lines:
  - 63
  - 66
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another account
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  fn: owner()(address)
  is: '0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1'
  says: the owner, whose signature breedPuppyByDoggo accepts, at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1'
  is: 35
  says: the owner has sent transactions, so its key is live
  for:
  - justification
- id: supply
  call: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  fn: totalSupply()(uint256)
  is: 0
  says: no puppy exists at this address at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: no-1271
  bytecode: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe974e47ac674f0326975ff4d091eccbc14e92b83'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e974e47a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Puppy (verified): breedPuppyByDoggo accepts only the owner''s ecrecover signature, no ERC-1271;
    signed breeding is off at the block but the live owner can turn it on with setBreedMode (dormant, not closed);
    transferOwnership changes the key. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: breedPuppyByDoggo ecrecovers and requires signatory == owner() (Puppy.sol:143,145), no 1271 selector; off but setBreedMode can enable; transferOwnership rotates; node reads match"
  claims: "33ad0f7a0d9e10f31afad5829f3c94b4d20a95474eed461dfd27dca3634d6451"
related: []
---

## What happens

Puppy lets a doggo owner breed a puppy with the contract owner's ECDSA signature. Breeding by signature is off, no puppy exists and it holds no ETH; the owner can turn it on. Then an owner account with real code breaks it; an EIP-7702 delegation keeps working.

## Evidence

- [breedPuppyByDoggo](https://etherscan.io/address/0xe974e47ac674f0326975ff4d091eccbc14e92b83#code) recovers the signature with ECDSA and accepts only the owner's address; the code never asks that account.
- [setBreedMode and transferOwnership](https://etherscan.io/address/0xe974e47ac674f0326975ff4d091eccbc14e92b83#code) turn signed breeding on, which is off, and hand over the owner.
- The owner at the block is [0x481d…d9e1](https://etherscan.io/address/0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1), an account without code.

## Reviewer notes

### Mechanism

breedPuppyByDoggo (Puppy.sol, lines 125-164) requires mintIsActive and breedByDoggoIsActive, that the caller is doggoOwner and pays at least breedPrice, builds an EIP-712 digest of the breed terms, recovers it with ecrecover (line 143) and requires the recovered address to equal owner() (line 145). It then mints a puppy to the caller and pays the doge owner. Neither isValidSignature selector is in the code, so an owner with real code is never asked. At the block mintIsActive is true and breedByDoggoIsActive is false, so the signed path is dormant; the owner can turn it on with setBreedMode (lines 241-244). The signing key is owner(); transferOwnership (Ownable.sol, lines 63-67) is the only way to change it, and it moves every owner right with it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a closed path: breedByDoggoIsActive is false at the block, but the owner, an account without code that has sent 35 transactions, can turn it on with setBreedMode; the path is dormant, not closed.
- Ruled out: a direct path for the doggo owner: breedPuppyByOwner (lines 100-120) mints without a signature, but only the owner can call it and it takes no payment, so a doggo owner cannot breed on its own.
- Ruled out: an owner of zero, which would let a failed recovery match: owner() is 0x481d9c7624a0f01333fbaf2cbef81b56977cd9e1 at the block.
- Ruled out: use of this address: totalSupply() is 0 and the contract holds no ETH at the block; the dossier lists no call in the 90 days to the block. The other address with this code is not named in the study's data, so it was not compared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
