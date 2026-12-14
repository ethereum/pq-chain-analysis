---
id: pawnshop-f0d9300d-rotate-signer-before-migrating
format: 2
title: PawnShop must replace its price attester before the attester key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Floors stop verifying if the attester's one key moves to real code; the owner can replace the attester.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  name: PawnShop
  code: verified
  code_url: https://etherscan.io/address/0xf0d9300d7d891bc842da540cc4ddef050da9bcd4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Queue a new attester with queueAttester before the attester contract's key moves to real code.
evidence_level: source
checks:
- id: call-path
  source: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  file: src/OracleAttestation.sol
  line: 162
  has: SignatureChecker.isValidSignatureNowCalldata(oracleSigner, attestationDigest(a), signature)
  says: attestations are verified against oracleSigner
  for:
  - evidence-1
  - justification
  - what
- id: pawn-fresh
  source: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  file: src/PawnShop.sol
  line: 386
  has: if (!floorFresh(collection)) revert StaleFloor();
  says: pawn needs a fresh floor
  for:
  - what
- id: signer
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: oracleSigner()(address)
  is: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  says: the attester at the block
  for:
  - what
- id: signer-code
  code: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  is: contract
  says: the attester is a contract
  for:
  - evidence-2
- id: registry-key
  bytecode: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  has: 735598aa9146215bc13eb26f2c692ad1461fd3298214
  says: the attester compares (PUSH20 key, EQ) with the constant key 0x5598aa91
  for:
  - evidence-2
  - justification
  - what
- id: registry-precompile
  bytecode: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  has: 60015afa
  says: the attester calls the ecrecover precompile with all gas
  for:
  - evidence-2
  - justification
  - what
- id: key-eoa
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester key has no code today
  for:
  - justification
- id: setter
  source: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  file: src/PawnShop.sol
  lines:
  - 294
  - 302
  has: function queueAttester(address signer) external onlyOwner {
  says: the owner queues a new attester, executed after the timelock
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: owner()(address)
  is: '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
  says: the owner
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
  min: 11
  says: the owner has sent transactions
  for:
  - justification
- id: paused
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: newLoansPaused()(bool)
  is: 'false'
  says: new loans are not paused
  for:
  - what
- id: fresh
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: floorFresh(address)(bool)
  args:
  - '0x0000ec93127baa929e58e97dd0095a2bfb38ec1d'
  is: 'false'
  says: the preset collection's floor is stale at the block
  for:
  - what
- id: floor
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: floors(address)(uint256,uint64,uint64,uint64)
  args:
  - '0x0000ec93127baa929e58e97dd0095a2bfb38ec1d'
  is:
  - '1940000000000000000'
  - '1791569562'
  - '1791655962'
  - '1791578879'
  says: the last floor expired at 1791655962 (2026-10-10)
  for:
  - what
- id: next-loan
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: nextLoanId()(uint256)
  is: '1'
  says: no loan has been made
  for:
  - what
- id: last-floor
  tx: '0x18a8316d49206e1d2128541778f873f2df034ca12c9914a6fe776c8d253defaf'
  to: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  ok: true
  says: the last floor submission succeeded on 2026-10-09
  for:
  - what
- id: shop-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  is: '0'
  says: PawnShop holds no ETH
  for:
  - whose
- id: pool
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: lendingPool()(address)
  is: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  says: the lending pool that funds new loans
  for:
  - whose
- id: pool-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  is: '5000000000000000'
  says: the pool holds 0.005 WETH
  for:
  - whose
- id: pool-supply
  call: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000'
  says: the pool has 5e21 shares in all
  for:
  - whose
- id: owner-shares
  call: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
  is: '5000000000000000000000'
  says: the owner holds every pool share, so the money at stake is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0d9300d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no check backs whose money it is; PawnShop holds 0 and the lending pool''s 0.005 WETH
    is all the owner''s shares, so the card should say operator and back it with a check (the card was edited after
    this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PawnShop: floor attestations go to attester 0x1ff0fb56, which ecrecovers against one key fixed
    in its code; if that key''s account takes real code, pawn() reverts StaleFloor. The live owner can queue a new
    attester (48-hour delay). The first refuter''s disagreement with the removal led the author to this card; the
    second refuter''s objection (whose) resolved: whose is operator, backed by the pool''s WETH and the owner''s
    shares. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. New loans not live now.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5eeb83f7f9fd074089d622a66169fc08c391fb7a02be0423787a957bfbf59c24"
related: []
---

## What happens

PawnShop lends against NFTs only on a fresh floor price, checked by its attester contract against one key fixed in its code. If that key's account takes real code, floors fail and new loans stop until the owner swaps attesters. Loans are unpaused; the last floor expired 2026-10-10; no loan exists.

## Evidence

- [submitFloor](https://etherscan.io/address/0xf0d9300d7d891bc842da540cc4ddef050da9bcd4#code) verifies each floor against oracleSigner, and queueAttester lets the owner replace it after 48 hours.
- The [attester contract](https://etherscan.io/address/0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50#code) compares the ecrecover result with one key held in its code.

## Reviewer notes

### Mechanism

submitFloor (PawnShop.sol 334-365) calls _verifyAttestation (OracleAttestation.sol 157-165), which uses SignatureChecker.isValidSignatureNowCalldata on oracleSigner. oracleSigner is the contract 0x1ff0fb56, so the ERC-1271 branch is taken (SignatureChecker.sol 49-54). That contract's isValidSignature calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and compares the result with the constant 0x5598aa9146215bc13eb26f2c692ad1461fd32982 (an account with no code, nonce 0, presumed live). Under EIP-8151 that key recovers nothing once its account has real code, so isValidSignature fails, submitFloor reverts with BadSignature, the floor goes stale and pawn() reverts with StaleFloor (line 386). extend and startAuction also need a fresh floor (lines 437, 479). The owner 0x23e5 (EOA, nonce 11) queues a new attester (queueAttester, 294-297); anyone executes it after 48 hours (executeAttester, 299-302).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in PawnShop: it exists and is taken (the attester has code); the effect is inside the attester contract, whose key is fixed in its code, so that contract may get its own row.
- Ruled out: a fixed gas amount: the attester forwards all gas to the precompile (GAS before STATICCALL).
- Ruled out: funds held by users: PawnShop holds no ETH and the pool's only shareholder is the owner, so the money at stake is the operator's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
