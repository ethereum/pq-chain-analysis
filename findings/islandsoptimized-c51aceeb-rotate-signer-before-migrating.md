---
id: islandsoptimized-c51aceeb-rotate-signer-before-migrating
format: 2
title: Battle Island fusion stops if its game signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the game key's holder moves that account to real code, and the owner can set
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  name: IslandsOptimized
  code: verified
  code_url: https://etherscan.io/address/0xc51aceeb024813f4639a3dadd7f5fe94f42205f6#code
  copies: 1
  admin: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the owner set a fresh game signer and oracle before the game key's account takes real code.
evidence_level: source
checks:
- id: fusion-recover
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 225
  has: ECDSA.recover(digest, proof.signature) != gameSigner
  says: each fusion proof's signature is recovered with ECDSA and must equal the stored gameSigner key
  for:
  - evidence-1
  - justification
  - what
- id: fusion-ownership
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 229
  has: ownerOf(proof.inputATokenId) != msg.sender
  says: fusion consumes lands the caller owns
  for:
  - what
  - whose
- id: fusion-mint
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 262
  has: _mint(msg.sender, newTokenId);
  says: fusion mints the new second-generation land to the caller
  for:
  - what
  - whose
- id: gen2-mint
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 251
  has: newTokenId = nextGen2TokenId++;
  says: each fusion mints exactly one sequential second-generation token id
  for:
  - evidence-3
- id: gen2-start
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 86
  has: GEN2_START_ID = 10_001
  says: second-generation ids start at 10,001, so a next id of 10,359 means 358 fusion mints
  for:
  - evidence-3
- id: sync-recover
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 295
  has: if (signer != gameOracle && signer != owner()) revert InvalidSignature();
  says: a dead-land sync signature must come from the stored gameOracle key or the contract owner
  for:
  - evidence-1
  - what
- id: sync-marks
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 301
  has: isDead[tokenId] = true;
  says: a valid sync marks the land dead on chain
  for:
  - what
- id: dead-soulbound
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 496
  has: if (isDead[tokenId]) revert DeadLandSoulbound(tokenId);
  says: a dead land can never be transferred again
  for:
  - what
- id: set-signer
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  lines:
  - 432
  - 434
  has: function setGameSigner(address signer) external onlyOwner { if (signer == address(0)) revert InvalidAddress();
    gameSigner = signer;
  says: the owner-only setGameSigner replaces the fusion key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-oracle
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  lines:
  - 438
  - 440
  has: function setGameOracle(address oracle) external onlyOwner { if (oracle == address(0)) revert InvalidAddress();
    gameOracle = oracle;
  says: the owner-only setGameOracle replaces the sync key
  for:
  - action
  - evidence-2
- id: gen1-cap
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 85
  has: MAX_GEN1_SUPPLY = 10_000
  says: the first-generation supply is capped at 10,000
  for:
  - evidence-3
- id: token-name
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: contracts/IslandsOptimized.sol
  line: 150
  has: ERC721OpenZeppelin("Battle Island", "BISLE")
  says: the token is Battle Island (BISLE)
  for:
  - what
- id: ecdsa-zero
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: that invalid-signature error reverts the whole call
  for:
  - what
- id: ecdsa-route
  source: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 89
  - 90
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: recover() routes the error to that revert
  for:
  - what
- id: signer-key
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: gameSigner()(address)
  is: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  says: the stored fusion key at the block
  for:
  - evidence-2
  - what
- id: oracle-key
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: gameOracle()(address)
  is: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  says: the stored sync key is the same account as the fusion key
  for:
  - evidence-2
  - what
- id: owner-key
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: owner()(address)
  is: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
  says: the owner that can replace both keys
  for:
  - action
  - evidence-2
  - what
- id: not-paused
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: gen2-count
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: nextGen2TokenId()(uint256)
  is: 10359
  says: the next second-generation id is 10,359 at the block, so 358 fusion mints have happened
  for:
  - evidence-3
  - whose
- id: gen1-count
  call: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  fn: nextTokenId()(uint256)
  is: 10001
  says: 'the next first-generation id is 10,001 at the block: all 10,000 are minted'
  for:
  - evidence-3
- id: key-code
  code: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  is: empty
  says: the game key's account holds no code today, so its signatures recover
  for:
  - evidence-2
  - justification
- id: key-nonce
  nonce: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  is: 0
  says: the game key has never sent a transaction
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
  is: empty
  says: the owner's account holds no code, so its key signs and it can call the setters
  for:
  - what
- id: owner-nonce
  nonce: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
  min: 1
  says: the owner has sent transactions, a live account
  for:
  - justification
- id: in-use-tx
  tx: '0x889b574a16d696056037ed1f4ebc177632cc768907cf8ce0ac9b2ee058a485d7'
  to: '0xc51aceeb024813f4639a3dadd7f5fe94f42205f6'
  ok: true
  says: a transfer-approval call to this contract succeeded at block 26,384,054
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c51aceeb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IslandsOptimized ''Battle Island'' BISLE (verified source): fuseLands records a second-generation
    land only on a signature from the stored gameSigner, and setLandDead syncs dead lands on a signature from the
    same key (also gameOracle) or the contract owner — both trusted keys are the same codeless EOA (0x629aedd9,
    never-transacting), replaceable only by the owner''s setGameSigner/setGameOracle (owner a separate live EOA,
    nonce 16). Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — once that key''s account takes real code,
    every fusion reverts and dead-land syncing works only on the owner''s signature, until the owner rotates; an
    EIP-7702 delegation keeps working. State at the block: not paused, all 10,000 gen-1 lands minted, 358 gen-2
    lands fused (players rely on the fusion path), the 90-day window held only transfer approvals (stated). 0 ETH
    held; no fault usable today. Author and refuter agree (26 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check returned ok: fusion (line 225) and sync (295) recover with ECDSA against stored owner-replaceable keys that hold no code at the block; no ERC-1271 or other path; PQ-17 fits."
  claims: "a32bfa646f2076e7550db228be200fda3e7e7bd02fb5faf46d48adfb72d2eb86"
related: []
---

## What happens

A player fuses two of their lands only on the game signer key's signature. Lands die on that key's or the owner's signature. If that key's account takes real code, fusion reverts until the owner sets a new key; an EIP-7702 delegation still works. Syncing then works only on the owner's signature.

## Evidence

- The [verified source](https://etherscan.io/address/0xc51aceeb024813f4639a3dadd7f5fe94f42205f6#code) recovers each fusion signature with ECDSA and requires the stored game signer; land syncing accepts that key or the owner.
- The [game key](https://etherscan.io/address/0x629a472f9acb8b2615b55eb73e443ffe1293edd9) is one account with no code that has never sent a transaction; the [owner](https://etherscan.io/address/0xdb3350cc67c3623c5724e4708bdf91200e83aa42) can replace it with one call.
- At the block the contract is not paused, its 10,000 first-generation lands are all minted, and 358 fused second-generation lands have been minted; [a recent approval call](https://etherscan.io/tx/0x889b574a16d696056037ed1f4ebc177632cc768907cf8ce0ac9b2ee058a485d7) succeeded.

## Reviewer notes

### Mechanism

fuseGen2WithState takes a player's two land tokens and a game-signed proof: a deadline, the caller's nonce, an EIP-712 digest and a signature. It recovers the signature with ECDSA and requires the stored gameSigner (line 225), burns the caller's two lands (248-249) and mints one second-generation land to the caller (262). syncDeadLands (281) and syncDeadLandsBatch (317) take proofs signed by the stored gameOracle or the contract owner (295, 330) and set isDead on existing tokens (301, 337); a dead land can never be transferred again (496). No other function writes the keys or isDead. Both keys start as the constructor's initial owner (156-157); only the owner can replace them (setGameSigner 432, setGameOracle 438, both onlyOwner). At the block both keys are one EOA with no code that has never sent a transaction; the owner is a separate EOA with no code; the contract is not paused. OpenZeppelin's ECDSA.recover treats a recovery that returns no address as an invalid signature and reverts (152-154, 27, 89-90), so once the game key's account holds real code, every fusion call and every sync proof signed by that key reverts. The owner's signature keeps syncing working while that account has no code; if it takes code too, its direct calls still set fresh keys (EIP-8151 changes recoveries, not callers). An EIP-7702 delegation still recovers. The 358 minted second-generation lands show fusion has been used; the 90-day reads show five calls, all transfer approvals.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 or code-aware check exists: all three recovery sites compare the recovered address with plain ECDSA, and isValidSignature appears nowhere in the verified source.
- Ruled out: the address is the game contract itself, not an unused implementation: it is not a proxy, its 10,000 first-generation lands are all minted, 358 second-generation lands exist, and a transfer-approval call succeeded at block 26,384,054.
- Ruled out: the signed paths are open at the block: the contract is not paused and both keys are set and hold no code.
- Ruled out: no signatureless path exists: the owner-only functions set prices, URIs, royalties, pause and the keys only; none fuses lands or marks lands dead.
- Ruled out: not a signature another party already holds: each proof is recovered and consumed in the same call that acts on it, so the signer gains nothing by migrating.
- Ruled out: nothing fails with nobody migrating: the recovery forwards all gas (no fixed amount) and the study's reads show no recoveries by this address in their windows.
- Ruled out: the transfer validator set on this token (the Limit Break default address) governs transfers only; the two signed paths check signatures inside this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
