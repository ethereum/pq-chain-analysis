---
id: agglayerbridge-2a3dd3eb-snark-proof-release
format: 2
title: Polygon's shared bridge pays claims on exit roots a BN254 proof admits
status: confirmed
severity: MEDIUM
justification: A forged proof for one chain can drain every chain's deposits; the fix is a new verifier set through a timelock.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  name: "AgglayerBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a3dd3eb832af982ec71669e178424b10dca2ede#code
  proxy_of: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0f99738b2fc14d77308337f3e2596b63ae7bcc4a"
value:
  usd: 18459519
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move each rollup to a post-quantum verifier through the timelock's addNewRollupType and updateRollup.
evidence_level: source
sources:
- who: "skylenet:T-01a2743f-0a8a-75df-9f09-68ee665f7a32"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAsset pays against a global exit root the manager posts only after rollup.verifier.verifyProof (AgglayerManager 1263-1266); rollups 8, 13, 15 use fflonk 0x9b9671db with a 0x08 call"
  claims: "fca48c6c7c575e2a5b8c62a192c0073be4e68ce43ffbc86c928acc88754f3c4f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. At block 26,700,000 each vault would pay the bridge's vbUSDC, vbUSDT, vbWBTC and vbETH out in full; LUMIA has no pool on Ethereum. Value and rating unchanged."
  claims: "0f0494600a14d3dfcd14873c5d0615f64e1f119ada01ce3aabb2ff72076853b2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The vault payouts in full are checked at block 26,700,000; the web quotes are gone and the value is unchanged. Rest unchanged since my last reading."
  claims: "f9467f510c1049359b513ca538241c84ef73333c56644d131078ce6541b38dff"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the second-route clause, seven `second-` checks, `related` and one History line differ from main. Safe 5, timelock 3 days, proxy admin, replace-code run re-ran ok. MEDIUM stands."
  claims: "e11e2d3a635bf7ffacd9899913ab7b0c9fd34dd38ddb525dbaa04982cb8f4a1f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node balances match (5.7M USDT, 169.7M LUMIA, 4.0M USDC, 2,984 ETH) and they are the four largest; LUMIA $5.3M at DefiLlama's block-26,738,500 price is named as outside value.usd."
  claims: "aa4bf37220b953b80a7189efce89c8cabedaa96703832edfbaedbb54064dcd4d"
related:
- gnosissafe-242dae44-admin-owner-keys
- fflonkverifier-12-9b9671db-fflonk-bn254-proof
- fflonkverifier-0775e113-fflonk-verifier
- agglayergateway-130efdcb-sp1-proof
checks:
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  is: "5722504269502"
  says: "the contract holds 5.7 million USDT"
  for: [evidence-1, notes]
- id: sends-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee000000000000000000000000000000000000000000000000000005345fd58ebe"
  from: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  is: "0x"
  says: "the token lets the contract send all of its USDT to anyone"
  for: [evidence-1, notes]
- id: holds-lumia
  call: "0xd9343a049d5dbd89cd19dc6bca8c48fb3a0a42a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  is: "169746338355649581782860557"
  says: "the contract holds 169.7 million LUMIA"
  for: [evidence-1, notes]
- id: sends-lumia
  call: "0xd9343a049d5dbd89cd19dc6bca8c48fb3a0a42a7"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000008c692f70da6a1613f7030d"
  from: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its LUMIA to anyone"
  for: [evidence-1, notes]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  is: "3955483193678"
  says: "the contract holds 4.0 million USDC"
  for: [evidence-1, notes]
- id: sends-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee00000000000000000000000000000000000000000000000000000398f52bb14e"
  from: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its USDC to anyone"
  for: [evidence-1, notes]
- id: holds-native
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  is: "2983974206519013334421"
  says: "the contract holds 2,984 ETH"
  for: [evidence-1, notes]
- id: second-need
  call: "0x242dae44f5d8fb54b198d03a94da45b5a4413e21"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the Safe behind the second route needs 5 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x0f99738b2fc14d77308337f3e2596b63ae7bcc4a"
  fn: "owner()(address)"
  is: "0xef1462451c30ea7ad8555386226059fe837ca4ef"
  says: "the bridge's proxy admin obeys the timelock"
  for: [evidence-3, notes]
- id: second-2
  call: "0xef1462451c30ea7ad8555386226059fe837ca4ef"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x242dae44f5d8fb54b198d03a94da45b5a4413e21"]
  is: true
  says: "the Safe orders what the timelock does"
  for: [evidence-3, notes]
- id: second-3
  call: "0xef1462451c30ea7ad8555386226059fe837ca4ef"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "an order waits three days, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0x0f99738b2fc14d77308337f3e2596b63ae7bcc4a"
  from: "0xef1462451c30ea7ad8555386226059fe837ca4ef"
  data: "0x99a88ec40000000000000000000000002a3dd3eb832af982ec71669e178424b10dca2ede00000000000000000000000066e0120e3c965552a89acc37b03f762624bac5ad"
  is: "0x"
  says: "the timelock can replace the bridge's code"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x0f99738b2fc14d77308337f3e2596b63ae7bcc4a"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x99a88ec40000000000000000000000002a3dd3eb832af982ec71669e178424b10dca2ede00000000000000000000000066e0120e3c965552a89acc37b03f762624bac5ad"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1fa1138554aef44da6b2c6e8c268f9926d674ed1/multisig-power/fork/with-wait.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: claim-guard
  source: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  file: contracts/AgglayerBridge.sol
  line: 581
  has: _verifyLeafBridge(
  says: claimAsset first proves the deposit leaf against a global exit root
  for: [what, evidence-1]
- id: ger-check
  source: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  file: contracts/AgglayerBridge.sol
  line: 934
  has: revert GlobalExitRootInvalid();
  says: the global exit root must be one the exit root manager recorded
  for: [what, evidence-1]
- id: claim-pay
  source: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  file: contracts/AgglayerBridge.sol
  lines: [640, 641]
  has: .safeTransfer(destinationAddress, amount);
  says: a token native to Ethereum is paid from the bridge's own balance
  for: [what, evidence-1]
- id: no-cap
  source: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  file: contracts/AgglayerBridge.sol
  line: 972
  has: _setAndCheckClaimed(leafIndex, sourceBridgeNetwork);
  says: beyond the proof, a claim only marks its leaf used; no balance is kept per origin chain
  for: [justification, evidence-3]
- id: emergency
  call: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  fn: isEmergencyState()(bool)
  is: false
  says: claims are open at the block
  for: [notes]
- id: ger-manager
  call: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  fn: globalExitRootManager()(address)
  is: "0x580bda1e7a0cfae92fa7f6c20a3794f169ce3cfb"
  says: the bridge reads exit roots from this manager
  for: [notes]
- id: bridge-manager
  call: "0x2a3dd3eb832af982ec71669e178424b10dca2ede"
  fn: polygonRollupManager()(address)
  is: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  says: the bridge belongs to this rollup manager
  for: [what, evidence-2]
- id: manager-impl
  storage: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000015caf18ded768e3620e0f656221bf6b400ad2618"
  says: the manager runs the implementation whose source is cited
  for: [notes]
- id: aggregator-gate
  source: "0x15caf18ded768e3620e0f656221bf6b400ad2618"
  file: contracts/AgglayerManager.sol
  lines: [1156, 1165]
  has: ") external onlyRole(_TRUSTED_AGGREGATOR_ROLE) {"
  says: only the trusted aggregator submits batch proofs
  for: [what, justification]
- id: verify-call
  source: "0x15caf18ded768e3620e0f656221bf6b400ad2618"
  file: contracts/AgglayerManager.sol
  lines: [1263, 1266]
  has: "!IVerifierRollup(rollup.verifier).verifyProof(proof, [inputSnark])"
  says: the manager accepts batches when the rollup's verifier approves the proof
  for: [what, evidence-2]
- id: exit-root
  source: "0x15caf18ded768e3620e0f656221bf6b400ad2618"
  file: contracts/AgglayerManager.sol
  lines: [1191, 1194]
  has: globalExitRootManager.updateExitRoot(getRollupExitRoot());
  says: the proven exit root is pushed to the global exit root the bridge reads
  for: [what, evidence-2]
- id: rollup-8
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args: [8]
  is: ["0x78253e2e6120164bd826668a4c96db20f78a94c9", 31415, "0x9b9671db83cfcb4508bf361942488c5ca2b1286d", 12, "0x800b74cc35bf4a144cf70bc391c77822458509cc0d40d15e8643fc03c513df97", 48194, 46689, 30379, 7, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"]
  says: rollup 8 (chain 31415) uses the fflonk verifier 0x9b9671db
  for: [evidence-2]
- id: rollup-13
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args: [13]
  is: ["0x7ff0b5ff6eb8b789456639ac2a02487c338c1789", 752025, "0x9b9671db83cfcb4508bf361942488c5ca2b1286d", 12, "0x96afdf5da5a1c194a421fbef61c229c9f27dbdf1792c9dcad0578afa596f6101", 32477, 32477, 0, 7, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"]
  says: rollup 13 (chain 752025) uses the same fflonk verifier 0x9b9671db
  for: [notes]
- id: rollup-15
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: rollupIDToRollupDataV2Deserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint8,bytes32,bytes32)
  args: [15]
  is: ["0xb4ceb70e8778a9928fed6ecba1b03706a57b0ce8", 623, "0x9b9671db83cfcb4508bf361942488c5ca2b1286d", 12, "0x0000000000000000000000000000000000000000000000000000000000000000", 1, 0, 0, 7, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"]
  says: and so does rollup 15 (chain 623)
  for: [notes]
- id: deposit
  source: "0x66e0120e3c965552a89acc37b03f762624bac5ad"
  file: contracts/AgglayerBridge.sol
  line: 388
  has: ITokenWrappedBridgeUpgradeable(token).safeTransferFrom(
  says: bridgeAsset takes a token native to Ethereum from the depositing user into the bridge
  for: [whose]
- id: pairing
  bytecode: "0x9b9671db83cfcb4508bf361942488c5ca2b1286d"
  has: "60086107d05a03fa"
  says: the fflonk verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: aggregator-role
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4", "0x20a53dcb196cd2bcc14ece01f358f1c849aa51de"]
  is: true
  says: this account holds the trusted aggregator role
  for: [what, justification]
- id: aggregator-eoa
  code: "0x20a53dcb196cd2bcc14ece01f358f1c849aa51de"
  is: empty
  says: the aggregator is a plain ECDSA account
  for: [what]
- id: update-src
  source: "0x15caf18ded768e3620e0f656221bf6b400ad2618"
  file: contracts/AgglayerManager.sol
  lines: [948, 953]
  has: rollup.verifier = newRollupType.verifier;
  says: moving a rollup to a new rollup type replaces its verifier
  for: [action, justification]
- id: add-role
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xac75d24dbb35ea80e25fab167da4dea46c1915260426570db84f184891f5f590", "0xef1462451c30ea7ad8555386226059fe837ca4ef"]
  is: true
  says: the timelock holds ADD_ROLLUP_TYPE_ROLE
  for: [action, justification]
- id: update-role
  call: "0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x66156603fe29d13f97c6f3e3dff4ef71919f9aa61c555be0182d954e94221aac", "0xef1462451c30ea7ad8555386226059fe837ca4ef"]
  is: true
  says: the timelock holds UPDATE_ROLLUP_ROLE
  for: [action, justification]
- id: min-delay
  call: "0xef1462451c30ea7ad8555386226059fe837ca4ef"
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock acts after at least three days
  for: [justification]
- id: unpriced-vbusdc
  call: "0x53e82abbb12638f09d9e624578ccb666217a765e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "5585081284563"
  says: "at block 26,700,000 it holds 5,585,081.28 vbUSDC"
  for: [what, notes]
- id: redeem-vbusdc
  call: "0x53e82abbb12638f09d9e624578ccb666217a765e"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "5585081284563"
  says: "its vault would pay all of them out at once"
  for: [notes]
- id: unpriced-vbusdt
  call: "0x6d4f9f9f8f0155509ecd6ac6c544ff27999845cc"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "2518949495130"
  says: "at block 26,700,000 it holds 2,518,949.50 vbUSDT"
  for: [what, notes]
- id: redeem-vbusdt
  call: "0x6d4f9f9f8f0155509ecd6ac6c544ff27999845cc"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "2518949495130"
  says: "its vault would pay all of them out at once"
  for: [notes]
- id: unpriced-vbwbtc
  call: "0x2c24b57e2ccd1f273045af6a5f632504c432374f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "7685835006"
  says: "at block 26,700,000 it holds 76.86 vbWBTC"
  for: [what, notes]
- id: redeem-vbwbtc
  call: "0x2c24b57e2ccd1f273045af6a5f632504c432374f"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "7685835006"
  says: "its vault would pay all of them out at once"
  for: [notes]
- id: unpriced-vbeth
  call: "0x2dc70fb75b88d2eb4715bc06e1595e6d97c34dff"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "1345179916070938721066"
  says: "at block 26,700,000 it holds 1,345.18 vbETH"
  for: [what, notes]
- id: redeem-vbeth
  call: "0x2dc70fb75b88d2eb4715bc06e1595e6d97c34dff"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "1345179916070938721066"
  says: "its vault would pay all of them out at once"
  for: [notes]
- id: unpriced-lumia
  call: "0xd9343a049d5dbd89cd19dc6bca8c48fb3a0a42a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a3dd3eb832af982ec71669e178424b10dca2ede"]
  at: 26700000
  is: "169308837355649581782860557"
  says: "at block 26,700,000 it holds 169,308,837.36 LUMIA"
  for: [what, notes]
---

## What happens

This bridge holds the deposits of every chain on Polygon's rollup manager, vault tokens like vbUSDC among them, and pays claims proven against an exit root. Some chains get one only when a BN254 fflonk proof verifies. With the setup secret and the aggregator's key, a false root releases any token.

## Evidence

- [claimAsset](https://etherscan.io/address/0x66e0120e3c965552a89acc37b03f762624bac5ad#code) proves the deposit against a recorded global exit root, then pays from the bridge's balance. The bridge holds 5.7 million USDT, 169.7 million LUMIA, 4.0 million USDC and 2,984 ETH.
- The [rollup manager](https://etherscan.io/address/0x15caf18ded768e3620e0f656221bf6b400ad2618#code) posts a chain's exit root once its verifier passes; rollup 8's [verifier](https://etherscan.io/address/0x9b9671db83cfcb4508bf361942488c5ca2b1286d#code) ends in a BN254 pairing call.
- A [claim](https://etherscan.io/address/0x66e0120e3c965552a89acc37b03f762624bac5ad#code) only marks its leaf used: no balance per chain limits which chain's root releases the others' deposits. Five forged keys of its upgrade Safe replace the code after three days.

## Reviewer notes

### Mechanism

claimAsset (AgglayerBridge lines 562-574) calls _verifyLeafBridge (line 581), which looks up the global exit root in 0x580bda1e (reverting at line 934 when unknown), checks the Merkle proofs and marks the leaf claimed (line 972), then pays: ETH by call, a token native to Ethereum by safeTransfer from its balance (lines 640-641). AgglayerManager (proxy 0x5132a183, implementation 0x15caf18d) verifyBatchesTrustedAggregator is gated to the trusted aggregator (lines 1156-1165, a plain account), calls rollup.verifier.verifyProof (lines 1263-1266) and pushes the new rollup exit root (lines 1191-1194). Rollups 8, 13 and 15 (chains 31415, 752025 and 623) use FflonkVerifier_12 0x9b9671db, a snarkjs fflonk verifier ending in one call to precompile 0x08. The tokens it holds are users' deposits: bridgeAsset pulls them from the depositor (line 388). A quantum computer that derives the trapdoor and the aggregator's key settles a false exit root for one of those chains, which then proves claims for any token the bridge holds; nothing caps them per chain. Fix path: the timelock 0xef146245 (3-day delay) holds ADD_ROLLUP_TYPE_ROLE and UPDATE_ROLLUP_ROLE to move rollups to a new verifier (lines 948-953), which needs a new deployment and prover: MEDIUM, as on the verifier's card. Against a classical attacker who breaks BN254 but not secp256k1, the trusted aggregator's ECDSA key remains a second barrier: no path lets anyone else post a verified batch.

### Checks

- Every read is at block 26,628,000: the bridge's emergency state, exit root manager and rollup manager, the manager's implementation slot, the data of rollups 8, 13 and 15, the pairing call bytes, the aggregator role and its code, the timelock's roles and delay.
- The scaffold values the bridge at $18,459,519: 2,983.97 ETH and 37 priced tokens.
- Not read: which chains' pessimistic routes reach this bridge through the gateway (carded LOW).
- The vault tokens are shares: at block 26,700,000 each vault would have paid the bridge's in full. They and the bridge's 169.3 million LUMIA have no approved price, so all stay out of the value.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: LUMIA $5.3M. So large a holding may not sell at that price.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the fflonk verifiers are carded.
- 2026-12-14: confirmed on #2632: rollups 13 and 15 read on the same verifier, and the deposit path checked for whose; rating MEDIUM as the lead ruled on #2599.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x242dae44 reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: its largest holdings named (#209).
