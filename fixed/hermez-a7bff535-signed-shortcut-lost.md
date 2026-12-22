---
id: hermez-a7bff535-signed-shortcut-lost
format: 2
title: Hermez users whose accounts take real code lose signed account creation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed account creation stops for accounts with real code; their own call still opens the
  account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7bff53521c43fc50bbaee79c05527c959d0a571'
  name: Hermez
  code: verified
  code_url: https://etherscan.io/address/0xd66c59a25735e8863323eb979f984da34f54033c#code
  proxy_of: '0xd66c59a25735e8863323eb979f984da34f54033c'
  copies: 2
  family: 667f1bbea1382557c4af1675de3dd757
  upgradeable: 'yes'
  admin: '0xb1a453a21b21c45134590a2f01a2356d26cac103'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have holders whose accounts take real code open rollup accounts with their own addL1Transaction call, not
  a signed authorisation.
evidence_level: source
checks:
- id: recover
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/lib/HermezHelpers.sol
  line: 300
  has: address ethAddress = ecrecover(messageDigest, v, r, s);
  says: _checkSig recovers the signer of the account authorisation with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/lib/HermezHelpers.sol
  lines:
  - 302
  - 305
  has: ethAddress != address(0)
  says: _checkSig reverts when ecrecover returns nothing
  for:
  - evidence-1
  - justification
  - what
- id: coord
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/Hermez.sol
  lines:
  - 856
  - 861
  has: ethAddress = _checkSig(babyPubKey, r, s, v);
  says: a signed L1-coordinator transaction takes the recovered address as the account's Ethereum address
  for:
  - evidence-1
  - what
- id: direct
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/Hermez.sol
  lines:
  - 418
  - 419
  has: msg.sender,
  says: addL1Transaction queues the transaction for the caller's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: create
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/Hermez.sol
  lines:
  - 475
  - 479
  has: babyPubKey != 0
  says: fromIdx 0 with a rollup key is an account creation
  for:
  - action
  - evidence-2
  - what
- id: open
  call: '0xa7bff53521c43fc50bbaee79c05527c959d0a571'
  data: '0xc727305300000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: an account creation by a direct call of addL1Transaction succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lastbatch
  call: '0xa7bff53521c43fc50bbaee79c05527c959d0a571'
  fn: lastL1L2Batch()(uint64)
  is: 12090324
  says: the last L1 batch was forged at block 12,090,324
  for:
  - evidence-3
  - what
- id: boot
  call: '0xac4224a5a7d1cb789edd45159b986a86a670bd23'
  fn: getBootCoordinator()(address)
  is: '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  says: the auction's boot coordinator
  for:
  - evidence-3
  - what
- id: canforge
  call: '0xac4224a5a7d1cb789edd45159b986a86a670bd23'
  fn: canForge(address,uint256)(bool)
  args:
  - '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  - 26438999
  is: true
  says: the boot coordinator may forge at the block
  for:
  - evidence-3
  - what
- id: bootnonce
  nonce: '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  is: 7662
  says: the boot coordinator is an account that has sent transactions
  for:
  - what
- id: auction
  call: '0xa7bff53521c43fc50bbaee79c05527c959d0a571'
  fn: hermezAuctionContract()(address)
  is: '0xac4224a5a7d1cb789edd45159b986a86a670bd23'
  says: this rollup asks that auction who can forge
  for:
  - what
- id: deposit
  source: '0xd66c59a25735e8863323eb979f984da34f54033c'
  file: contracts/hermez/Hermez.sol
  lines:
  - 385
  - 388
  has: loadAmount == msg.value
  says: ETH enters as users' deposits into their rollup accounts
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7bff53521c43fc50bbaee79c05527c959d0a571'
  is: 100000000000000000
  says: the rollup holds 0.1 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7bff535, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hermez proxy (verified): the coordinator''s signed account creation recovers the user by ECDSA (no
    ERC-1271), and the same creation stays open through the user''s own addL1Transaction, which works from any caller.
    Dormant (last batch at block 12,090,324) but the boot coordinator can still forge. PQ-19, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hermez proxy (verified): the coordinator's signed account creation recovers the user by ECDSA (no ERC-1271), and the same creation stays open through the user's own addL1Transaction, which works fr..."
  claims: "9f922ed01cd3f6a1a12b704d5c1614c032229f7b4ab0334619af3d99eeb3d706"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hermez: _checkSig uses ecrecover only and addL1Transaction queues the caller's own account; the path is dormant since block 12,090,324 but the boot coordinator can still forge."
  claims: "9f922ed01cd3f6a1a12b704d5c1614c032229f7b4ab0334619af3d99eeb3d706"
related: []
---

## What happens

A coordinator can open a rollup account for an address that signs an ECDSA authorisation of its rollup key. An account with real code cannot sign it but can open the account by its own call; an EIP-7702 delegation still signs. No batch since block 12,090,324; the boot coordinator can still forge.

## Evidence

- [_checkSig](https://etherscan.io/address/0xd66c59a25735e8863323eb979f984da34f54033c#code) recovers the signer with ecrecover and reverts on zero; coordinator account creation uses it.
- [addL1Transaction](https://etherscan.io/address/0xd66c59a25735e8863323eb979f984da34f54033c#code) queues an account creation for the caller itself, with no signature.
- The [proxy](https://etherscan.io/address/0xa7bff53521c43fc50bbaee79c05527c959d0a571#readProxyContract) last forged an L1 batch at block 12,090,324; its auction still lets the boot coordinator forge.

## Reviewer notes

### Mechanism

forgeBatch (Hermez.sol) builds the L1 data in _buildL1Data: for each L1-coordinator transaction with v != 0 it calls _checkSig (lines 856-861), which hashes an EIP-712 Authorise message over the BabyJubJub key, calls ecrecover (HermezHelpers.sol line 300) and requires a non-zero result (302-305); the recovered address becomes the new account's ethAddress, with zero amounts and toIdx 0. With v == 0 the account gets the internal-only address 0xFFfF...FfFF (lines 80-84, 856), not tied to any user. The direct path is addL1Transaction with fromIdx 0, a non-zero babyPubKey (475-479) and zero amounts: it queues the same account leaf for msg.sender (418-419), and the next L1 batch must forge the queue. Under EIP-8151 ecrecover gives nothing for a signer with real code, so _checkSig reverts and the whole forgeBatch reverts; a coordinator must leave such an authorisation out, and the user opens the account itself. State at block 26,438,999: lastForgedBatch 6, lastL1L2Batch 12,090,324, both queues empty, 0.1 ETH held; the auction's canForge is true for the boot coordinator 0xc3867Da5...3dE5 (an account with nonce 7,662), so the path is dormant and that coordinator can reopen it. A call of addL1Transaction(12345, 0, 0, 0, 0, 0, 0x) from an unrelated address succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _checkSig has none (HermezHelpers.sol lines 263-308).
- Ruled out: a coordinator path that creates an account for a user's address without a signature: with v == 0 the account's address is the internal-only constant (Hermez.sol lines 80-84, 856).
- Ruled out: a closed path: canForge is true at the block for the boot coordinator, so forging, and with it the signed path, can resume.
- Ruled out: a fixed gas amount: ecrecover is called in Solidity with all remaining gas, and the scan records no gas constant for the code.
- Ruled out: copies: the main Hermez proxy 0xa68d85df56e733a06443306a095646317b5fa633 runs another implementation (0x6d85d79d69b7e190e671c16e8611997152bd3e95, a different code hash); the implementation 0xd66c59a2...033c itself is uninitialized (registerTokensCount 0, hermezAuctionContract zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
