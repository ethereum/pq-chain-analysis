---
id: agglayerbridge-2a3dd3eb-snark-proof-release
format: 2
title: Polygon's shared bridge pays claims on exit roots a BN254 proof admits
status: candidate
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
reviews: []
related:
- fflonkverifier-12-9b9671db-fflonk-bn254-proof
- fflonkverifier-0775e113-fflonk-verifier
- agglayergateway-130efdcb-sp1-proof
checks:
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
---

## What happens

This bridge holds the deposits of every chain on Polygon's rollup manager and pays a claim proven against a recorded exit root. Chains such as 31415 get a new exit root only when a BN254 fflonk proof verifies. With the setup secret and the aggregator's key, one false root releases any token here.

## Evidence

- [claimAsset](https://etherscan.io/address/0x66e0120e3c965552a89acc37b03f762624bac5ad#code) proves the deposit against a recorded global exit root, then pays from the bridge's balance.
- The [rollup manager](https://etherscan.io/address/0x15caf18ded768e3620e0f656221bf6b400ad2618#code) posts a chain's exit root once its verifier passes; rollup 8's [verifier](https://etherscan.io/address/0x9b9671db83cfcb4508bf361942488c5ca2b1286d#code) ends in a BN254 pairing call.
- A [claim](https://etherscan.io/address/0x66e0120e3c965552a89acc37b03f762624bac5ad#code) only marks its leaf used: no balance per chain limits which chain's root releases the others' deposits.

## Reviewer notes

### Mechanism

claimAsset (AgglayerBridge lines 562-574) calls _verifyLeafBridge (line 581), which looks up the global exit root in 0x580bda1e (reverting at line 934 when unknown), checks the Merkle proofs and marks the leaf claimed (line 972), then pays: ETH by call, a token native to Ethereum by safeTransfer from its balance (lines 640-641). AgglayerManager (proxy 0x5132a183, implementation 0x15caf18d) verifyBatchesTrustedAggregator is gated to the trusted aggregator (lines 1156-1165, a plain account), calls rollup.verifier.verifyProof (lines 1263-1266) and pushes the new rollup exit root (lines 1191-1194). Rollups 8, 13 and 15 use FflonkVerifier_12 0x9b9671db, a snarkjs fflonk verifier ending in one call to precompile 0x08. A quantum computer that derives the trapdoor and the aggregator's key settles a false exit root for one of those chains, which then proves claims for any token the bridge holds; nothing caps them per chain. Fix path: the timelock 0xef146245 (3-day delay) holds ADD_ROLLUP_TYPE_ROLE and UPDATE_ROLLUP_ROLE to move rollups to a new verifier (lines 948-953), which needs a new deployment and prover: MEDIUM, as on the verifier's card.

### Checks

- Every read is at block 26,628,000: the bridge's emergency state, exit root manager and rollup manager, the manager's implementation slot, rollup 8's data, the pairing call bytes, the aggregator role and its code, the timelock's roles and delay.
- The scaffold values the bridge at $18,459,519: 2,983.97 ETH and 37 priced tokens.
- Not read: which chains' pessimistic routes reach this bridge through the gateway (carded LOW).

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the fflonk verifiers are carded.
