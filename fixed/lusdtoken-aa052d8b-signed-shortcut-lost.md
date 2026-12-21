---
id: lusdtoken-aa052d8b-signed-shortcut-lost
format: 2
title: 'Dormant LUSD copy: holders whose accounts take real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  name: LUSDToken
  code: verified
  code_url: https://etherscan.io/address/0xaa052d8b915c9311e5ea234dd24105d6208087a5#code
  copies: 2
  family: abfe7291dbc913b0cb79aa9d901bf8cb
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders of this LUSD copy whose accounts will take real code to approve spenders by a direct call instead
  of a signed permit.
evidence_level: bytecode
checks:
- id: no1271
  selector: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000'
  says: 2,000 LUSD of this copy exist
  for:
  - what
- id: tm
  call: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: troveManagerAddress()(address)
  is: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  says: the copy's TroveManager is 0x111bf64d...ee23
  for:
  - what
- id: pair-token0
  call: '0x01365a50da15e38e9fcc5ee193e67d4845ff118e'
  fn: token0()(address)
  is: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  says: the Uniswap pair 0x01365a50...118e trades this copy
  for:
  - evidence-3
- id: pair-reserves
  call: '0x01365a50da15e38e9fcc5ee193e67d4845ff118e'
  data: '0x0902f1ac'
  is: '0x000000000000000000000000000000000000000000000001bbd6d6ebbde7b02200000000000000000000000000000000000000000000000002185cc503b8d3910000000000000000000000000000000000000000000000000000000060c1295b'
  says: the pair holds 31.98 LUSD and 0.151 WETH; its reserves last changed at 1623271771 (2021-06-09)
  for:
  - evidence-3
- id: burn-tx
  tx: '0x2b5785f33339a1bc4619feee5047b0d5ddef958749d620477578045bf6309150'
  to: '0x7a250d5630b4cf539739df2c5dacb4c659f2488d'
  ok: true
  says: the liquidity withdrawal through the Uniswap V2 router succeeded
  for:
  - evidence-3
- id: burn-log
  logs: '0x01365a50da15e38e9fcc5ee193e67d4845ff118e'
  topic: '0xdccd412f0b1252819cb1fd330b93224ca42612892bb3f4f789976e6d81936496'
  from: 12602556
  to: 12602556
  count: 1
  says: the pair emitted a Burn at block 12,602,556, the block whose time its reserves still carry
  for:
  - evidence-3
- id: bal-dep
  call: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8e5c47a6866e97f5d561982ff80d39c436e573e'
  is: '1587174204161781052766'
  says: the deployer holds 1,587.17 of this copy
  for:
  - whose
- id: bal-4f1a
  call: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f1a87c85718269b711513acd9e898d68782d6fd'
  is: '16253140118535657375'
  says: a holder that bought through the pair has 16.25
  for:
  - whose
- id: redeem
  call: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  data: '0xbcd37526000000000000000000000000000000000000000000000004d3d12731608900000000000000000000000000004bde43c7f3ccdb060bc93f36bc5b0c44884fe46c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x42b9df65b219b3dd36ff330a4dd8f327a6ada990'
  reverts_with: 'TroveManager: Unable to redeem any amount'
  says: a holder's redemption against the remaining trove reverts at the block
  for:
  - notes
- id: lusd-logs
  logs: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  min: 31
  says: 'Liquity LUSD had 31 Transfers in the 2,000 blocks before the block: in use'
  for:
  - notes
- id: permit-src
  source: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  file: contracts/LUSDToken.sol
  lines:
  - 184
  - 190
  has: 'require(recoveredAddress == owner, ''LUSD: invalid signature'');'
  says: permit checks only the deadline, then requires the ECDSA-recovered address to equal the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  file: contracts/LUSDToken.sol
  lines:
  - 139
  - 142
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: permit-sel
  selector: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in this address's runtime code
  for:
  - evidence-1
  - what
- id: permit-bytes
  bytecode: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  has: 4c5553443a20696e76616c6964207369676e6174757265
  says: 'the ''LUSD: invalid signature'' revert string is in this address''s runtime code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: staticcall-gas
  bytecode: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  has: 855afa158015
  says: the ecrecover staticcall forwards gas() rather than a fixed amount
  for:
  - evidence-1
- id: tok-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  is: '0'
  says: the token itself holds no ETH
  for:
  - what
- id: trove-owner
  call: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  fn: getTroveFromTroveOwnersArray(uint256)(address)
  args:
  - '0'
  is: '0x4bde43c7f3ccdb060bc93f36bc5b0c44884fe46c'
  says: the one remaining trove belongs to 0x4bde…fe46c
  for:
  - what
- id: trove-coll
  call: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  fn: getTroveColl(address)(uint256)
  args:
  - '0x4bde43c7f3ccdb060bc93f36bc5b0c44884fe46c'
  is: '1411512207993041772'
  says: the 1.41 ETH is that trove's collateral
  for:
  - what
- id: trove-debt
  call: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  fn: getTroveDebt(address)(uint256)
  args:
  - '0x4bde43c7f3ccdb060bc93f36bc5b0c44884fe46c'
  is: '2000000000000000000000'
  says: its debt is 2,000 LUSD, the copy's whole supply
  for:
  - what
- id: approve-2025
  tx: '0x95dd0a52791de9d5286c8fa71888dad6d742ad79f1026e58f3658c25c75ec23a'
  to: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  ok: true
  says: a holder called approve on this token on 2025-08-13 (block 23,132,948)
  for:
  - evidence-2
  - what
- id: approval-log-2025
  logs: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 23132948
  to: 23132948
  count: 1
  has: 42b9df65b219b3dd36ff330a4dd8f327a6ada990
  says: the token emitted an Approval by holder 0x42b9… in block 23,132,948
  for:
  - evidence-2
  - what
- id: h42b9-deleg
  code: '0x42b9df65b219b3dd36ff330a4dd8f327a6ada990'
  is: delegation
  says: outside holder 0x42b9… has an EIP-7702 delegation, which keeps permit
  for:
  - what
- id: h42b9-bal
  call: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42b9df65b219b3dd36ff330a4dd8f327a6ada990'
  is: '89050000000000000000'
  says: 0x42b9… holds 89.05 of this copy
  for:
  - evidence-2
  - whose
- id: lp-dep
  call: '0x01365a50da15e38e9fcc5ee193e67d4845ff118e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8e5c47a6866e97f5d561982ff80d39c436e573e'
  is: '2194601866876996844'
  says: the deployer holds all the pair's LP but 1,001 wei
  for:
  - notes
- id: same-size
  code: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  is: contract
  bytes: 5297
  says: Liquity LUSD's runtime code is the same 5,297 bytes long
  for:
  - evidence-1
- id: own-size
  code: '0xaa052d8b915c9311e5ea234dd24105d6208087a5'
  is: contract
  bytes: 5297
  says: this address's runtime code is 5,297 bytes
  for:
  - evidence-1
- id: lusd-src
  source: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  file: contracts/LUSDToken.sol
  lines:
  - 189
  - 190
  has: 'require(recoveredAddress == owner, ''LUSD: invalid signature'');'
  says: Liquity's verified LUSDToken has the same permit check
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa052d8b-2, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dormant LUSD copy (Liquity code, unverified at this address; 2 addresses): permit ECDSA only
    (no ERC-1271) beside approve; outside holders keep 105.3 of 2,000 and one approved in 2025-08-13 (last transaction
    found); its system''s one trove holds 1.41 ETH against the whole supply. LOW -> INFORMATIONAL PQ-19, liveness,
    candidate. The refuter''s dormancy, collateral and bytecode fixes were redone by the author; the same refuter
    agreed. Owner item: the card header says code verified (tool fact) though this address is unverified.'
related: []
---

## What happens

Last transaction found: a holder's approve on 2025-08-13. Its system's one remaining trove holds 1.41 ETH of collateral against all 2,000 LUSD of this copy. Permit needs the owner's ECDSA signature. A holder whose account takes real code loses permit, keeps approve; EIP-7702 delegations still work.

## Evidence

- [Bytecode](https://etherscan.io/address/0xaa052d8b915c9311e5ea234dd24105d6208087a5#code), same code as Liquity's verified LUSDToken, has permit and the 'LUSD: invalid signature' revert, no ERC-1271.
- [Approve](https://etherscan.io/tx/0x95dd0a52791de9d5286c8fa71888dad6d742ad79f1026e58f3658c25c75ec23a) of a holder's whole 89.05 balance on 2025-08-13, the token's last transaction found.
- [Liquidity withdrawal](https://etherscan.io/tx/0x2b5785f33339a1bc4619feee5047b0d5ddef958749d620477578045bf6309150) from its Uniswap WETH pair on 2021-06-09, the pair's last activity found.

## Reviewer notes

### Mechanism

This address's code is unverified; it is the same 5,297-byte code as Liquity's verified LUSDToken 0x5f98805a...8ba0 (only immutables differ), and the dossier carries that source. Its runtime code has permit (selector d505accf) and the 'LUSD: invalid signature' revert; in the source permit checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (a staticcall forwarding gas(), no fixed gas amount) and requires it to equal the owner named, then sets the allowance. approve sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the runtime code. Under EIP-8151 an owner whose account has real code no longer recovers, so its permits fail; an EIP-7702 delegation still recovers. The token holds no ETH. Its system (TroveManager 0x111bf64d...ee23) has one remaining trove, owner 0x4bde43c7...fe46c, with 1.4115 ETH of collateral in the ActivePool against debt of 2,000 LUSD, the whole supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an unused or retired copy: holder 0x42b9df65b219b3dd36ff330a4dd8f327a6ada990 approved its whole balance on 2025-08-13 (block 23,132,948), the last transaction found; the system's one trove still holds 1.4115 ETH of collateral; the deployer-seeded Uniswap V2 pair 0x01365a50da15e38e9fcc5ee193e67d4845ff118e holds 0.151 WETH against 31.98 LUSD, all its LP but 1,001 wei with the deployer, and its blockTimestampLast (2021-06-09) shows no swap, mint or burn after the linked withdrawal; the reader ruled it a dormant copy.
- Ruled out: redeeming against the remaining trove: redeemCollateral for 89.05 LUSD from holder 0x42b9df65b219b3dd36ff330a4dd8f327a6ada990 reverts 'TroveManager: Unable to redeem any amount' at the block (the trove's net debt sits at the minimum); this is not an EIP-8151 effect.
- Ruled out: holders, rebuilt from the token's Transfer logs from its deployment (block 12,152,878) to block 12,182,877 and balanceOf at the block, which account for the whole 2,000 supply: deployer 0xf8e5c47a6866e97f5d561982ff80d39c436e573e 1,587.17; the system's gas pool, staking and stability pool 273.09; the pair 31.98; three other accounts 89.05, 16.25 and 2.45 (0x42b9df65... holds an EIP-7702 delegation, which still recovers).
- Ruled out: an ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards no fixed gas amount.
- Ruled out: the family's other address, Liquity LUSD 0x5f98805a4e8be255a32880fdec7f6728c6568ba0 (26,742,544.69 supply, 31 Transfers in blocks 26,437,000-26,438,999), is in use and has no row in review/added.jsonl or review/queue.tsv and no card; the reader can add it as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
