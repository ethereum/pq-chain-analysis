---
id: spiritanimals-97bea466-rotate-signer-before-migrating
format: 2
title: 'Spirit Animals: replace the mint signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  name: SpiritAnimals
  code: verified
  code_url: https://etherscan.io/address/0x97bea466d5689b9d75c10253efc819f37abbf13d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x877b380a5252e84f8a4bd37e2149ceb40f6058f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the mint signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: auth
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: contracts/SpiritAnimals.sol
  lines:
  - 73
  - 78
  has: 'toEthSignedMessageHash().recover(signature), "Auth: Reject");'
  says: while enableAuthMint is on, authMint recovers the signer with ECDSA and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mints
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: contracts/SpiritAnimals.sol
  line: 96
  has: function claim(uint8 quantity, bytes calldata signature) public callerIsUser authMint(quantity, signature)
    {
  says: claim runs the signature check
  for:
  - what
- id: free-fn
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: contracts/SpiritAnimals.sol
  line: 127
  has: function freeMint(uint8 quantity, bytes calldata signature) public callerIsUser authMint(quantity, signature)
    {
  says: freeMint runs the signature check
  for:
  - what
- id: oz-zero
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: ECDSA treats a zero recovery as an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: contracts/SpiritAnimals.sol
  lines:
  - 171
  - 173
  has: signer = signer_;
  says: setSigner, owner-only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  slot: '0x0a'
  is: '0x0000000000000000000000002e8dcde53a25351b76c1b7cb91a6d89a471d22b8'
  says: the stored signer at the block (slot 10)
  for:
  - what
- id: signer-code
  code: '0x2e8dcde53a25351b76c1b7cb91a6d89a471d22b8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: owner()(address)
  is: '0x877b380a5252E84F8a4bD37e2149CEB40F6058f1'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x877b380a5252e84f8a4bd37e2149ceb40f6058f1'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x877b380a5252e84f8a4bd37e2149ceb40f6058f1'
  min: 2400
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: paused()(bool)
  is: true
  says: the mints are paused at the block
  for:
  - what
- id: flags
  storage: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  slot: '0x0d'
  is: '0x04b000002ee000000000628a4ff000b1a2bc2ec5000006f05b59d3b200000101'
  says: the low byte (enableAuthMint) and the next (paused) are both 1
  for:
  - what
- id: toggle-pause
  source: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  file: contracts/SpiritAnimals.sol
  lines:
  - 204
  - 206
  has: paused = !paused;
  says: togglePause, owner-only, unpauses the mints
  for:
  - evidence-2
  - what
- id: totals
  storage: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  slot: '0x10'
  is: '0x000000000000000000000000000000b0000000000000000000000000000004c8'
  says: 'mintTotals: 1,224 claims, 176 Dutch and 0 free mints so far'
  for:
  - what
- id: claim-supply
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: claimSupply()(uint128)
  is: 1358
  says: the claim supply is 1,358, so 134 claims remain
  for:
  - what
- id: free-supply
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: freeSupply()(uint128)
  is: 115
  says: the free supply is 115, none minted
  for:
  - what
- id: free-start
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: freeStartTime()(uint64)
  is: 1653318000
  says: the free mint opened on 2022-05-23
  for:
  - what
- id: supply-full
  call: '0x97bea466d5689b9d75c10253efc819f37abbf13d'
  fn: totalSupply()(uint256)
  is: 2510
  says: the supply is at MAX_SUPPLY, so teamMint cannot mint
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97bea466, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SpiritAnimals NFT: claim and free mints accept an ECDSA signature only from the signer in slot 10;
    the live codeless owner can replace it with setSigner, so a signer moving to real code is a migration notice:
    PQ-17, INFORMATIONAL, rotate first. Both mints are paused at the block with 134 claim and 115 free tokens left;
    the owner can unpause them (togglePause), so the path is dormant, as the card says. teamMint is blocked at max
    supply; toggleAuthMinting would drop the check for everyone, a different act. Refuter agreed on every part.
    No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim and freeMint run authMint (ECDSA vs stored signer, lines 73-78, 96, 127); paused at the block with claimSupply 1358 vs 1224 minted and freeSupply 115 unminted; owner can togglePause and setSigner"
  claims: "2e2c577b9a075fd070163114f6932e47d81a94b29f1dbf3cc1aaa287e9ef967c"
related: []
---

## What happens

Spirit Animals' claim and free mints need an ECDSA signature from the signer key it stores. Both are paused at the block, with 134 claim and 115 free tokens left; the owner can unpause them. If the signer's account takes real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [authMint](https://etherscan.io/address/0x97bea466d5689b9d75c10253efc819f37abbf13d#code) recovers the signature with ECDSA and requires the stored signer; the code never asks that account.
- The [owner](https://etherscan.io/address/0x877b380a5252e84f8a4bd37e2149ceb40f6058f1), an account without code that has sent transactions, can replace the signer with setSigner and unpause the mints.

## Reviewer notes

### Mechanism

claim (line 96) and freeMint (line 127) run the authMint modifier (lines 72-81): while enableAuthMint is true it recovers, with OpenZeppelin ECDSA, the signer of msg.sender, quantity and the selector, and requires it to equal the stored signer (lines 74-78). Neither isValidSignature selector is in the code. setSigner (lines 171-173, onlyOwner) replaces the signer. Under EIP-8151 the recovery returns nothing for an account with real code, ECDSA reverts on a zero result (lines 169-171), and the mint is refused. At the block: signer (slot 10) is 0x2e8d...22b8, an account without code that has never sent a transaction; enableAuthMint and paused are both true (slot 13); mintTotals (slot 16) has 1,224 claims and 0 free mints, against claimSupply 1,358 and freeSupply 115; freeStartTime (2022-05-23) has passed. togglePause (lines 204-206) lets the owner, a live account without code, reopen both mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: the path closed for good: the mints are paused, but the owner (nonce 2,400 at the block, no code) can unpause with togglePause, and claim and free supply remain.
- Ruled out: a direct path for the same mint: teamMint is owner-only and requires totalSupply + quantity <= 2,510, and totalSupply is already 2,510; toggleAuthMinting lets the owner drop the signature check for everyone, which is a different act.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards the gas it needs; the scan found no constant gas.
- Ruled out: the dossier's example recovery transaction 0x65b6c35c... failed (status 0), so it is not cited; no replay is listed for this code.
- Ruled out: holdings: the scaffold read 0 ETH and no priced tokens; unpriced tokens were not read, so the card says nothing about holdings. withdrawAll lets the owner take ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
