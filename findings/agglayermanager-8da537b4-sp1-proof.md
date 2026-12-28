---
id: agglayermanager-8da537b4-sp1-proof
format: 2
title: AgglayerManager settles a rollup on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forger also needs the aggregator's key, 0x13b3eb34; the timelock can give that role to a new account by one call."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8da537b4806962951de147880f15d87e9a761a7d"
  name: "AgglayerManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8da537b4806962951de147880f15d87e9a761a7d#code
  proxy_of: "0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Through the timelock, give the aggregator role to a post-quantum account and revoke 0x13b3eb34."
evidence_level: trace
checks:
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: selector
  bytecode: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: manager-verify
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 1375
  has: ISP1Verifier(rollup.verifier).verifyProof(
  says: the manager checks a rollup's pessimistic proof with the rollup's SP1 verifier
  for: [what, evidence-1]
- id: manager-set
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 776
  has: rollup.verifier = verifier;
  says: a rollup's verifier can be set
  for: [what, notes]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: settle-tx
  tx: '0xa1cbfaf55f339746f2cecbc07f7853d25d462b1a3cff8e53aaacdc362c794f5e'
  to: '0x8da537b4806962951de147880f15d87e9a761a7d'
  ok: true
  says: the trusted aggregator settled rollup 1 with a pessimistic proof that went through the gateway to v6.1.0
  for: [what, evidence-1, evidence-2]
- id: rollup-type
  call: '0x8da537b4806962951de147880f15d87e9a761a7d'
  fn: rollupIDToRollupDataDeserialized(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint64,uint64,uint8)
  args: [1]
  is: ['0x3072b4227656d5e9770d35713d10549d202b9749', 1042, '0x0000000000000000000000000000000000000000', 0, '0x87fe01cf011d3d25284f34140650ac02d47f7a65289f34dfaa3678d224ab2ca3', 5182, 5182, 0, 0, 5182, 4, 2]
  says: the manager's one rollup uses the gateway (verifier type 2, ALGateway)
  for: [what, evidence-1, notes]
- id: rollup-count
  call: '0x8da537b4806962951de147880f15d87e9a761a7d'
  fn: rollupCount()(uint32)
  is: 1
  says: the manager has one rollup
  for: [notes]
- id: pp-route
  call: '0x130efdcbfe401064c85788850e2465c0228189e5'
  fn: pessimisticVKeyRoutes(bytes4)(address,bytes32,bool)
  args: ['0x0100000e']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', '0x00d14f977a6ec393014f300ad78d0761dc29435d3fa1e2626fa466bd3343578e', false]
  says: the pessimistic route that transaction used points to SP1's v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2, justification]
- id: gateway-branch
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 1369
  has: 'aggLayerGateway.verifyPessimisticProof('
  says: for a gateway rollup the manager verifies through the gateway
  for: [what, evidence-1]
- id: exit-root
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  line: 1387
  has: 'rollup.lastLocalExitRoot = newLocalExitRoot;'
  says: a passing proof sets the rollup's local exit root, which the bridge pays withdrawals against
  for: [what, notes]
- id: aggregator-only
  source: '0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b'
  file: AgglayerManager.sol
  lines: [1300, 1307]
  has: ') external onlyRole(_TRUSTED_AGGREGATOR_ROLE) nonReentrant {'
  says: only the trusted aggregator submits a pessimistic proof
  for: [what, justification, notes]
- id: aggregator
  call: '0x8da537b4806962951de147880f15d87e9a761a7d'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4', '0x13b3eb34ff65e7f612e195023c8f68dfee610c57']
  is: true
  says: the transaction's sender holds the trusted aggregator role
  for: [notes]
- id: freeze-fn
  source: '0x85c6948c944bb077f908156c6fbb7aeacfd60e07'
  file: AgglayerGateway.sol
  lines: [299, 301]
  has: ') external onlyRole(AL_FREEZE_PP_ROUTE_ROLE) {'
  says: the freeze role holder can freeze a pessimistic route
  for: [justification, action, notes]
- id: freeze-role
  call: '0x130efdcbfe401064c85788850e2465c0228189e5'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xca75ae4228cde6195f9fa3dbde8dc352fb30aa63780717a378ccfc50274355dd', '0xec607225abc934ba2c1f887ae6b5805003a207df']
  is: true
  says: the timelock holds the gateway's freeze role
  for: [justification, action, notes]
- id: add-role
  call: '0x130efdcbfe401064c85788850e2465c0228189e5'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0fdc2a718b96bc741c7544001e3dd7c26730802c54781668fa78a120e622629b', '0xec607225abc934ba2c1f887ae6b5805003a207df']
  is: true
  says: and its add-route role
  for: [action, notes]
- id: timelock-delay
  call: '0xec607225abc934ba2c1f887ae6b5805003a207df'
  fn: getMinDelay()(uint256)
  is: 3600
  says: the timelock's delay is one hour
  for: [notes]
- id: bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf2ac62e8ec641c327eabf02a2bbc5bd820c18bd4']
  is: '0'
  says: the rollup's bridge holds no ETH at the block
  for: [notes]
- id: "aggregator-plain"
  code: "0x13b3eb34ff65e7f612e195023c8f68dfee610c57"
  is: empty
  says: "the aggregator is an account with no code, one ECDSA key"
  for: [justification, notes]
- id: "aggregator-key"
  nonce: "0x13b3eb34ff65e7f612e195023c8f68dfee610c57"
  min: 568
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: "role-admin"
  call: "0x8da537b4806962951de147880f15d87e9a761a7d"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xec607225abc934ba2c1f887ae6b5805003a207df"]
  is: true
  says: "the timelock is the manager's default admin"
  for: [justification, action, notes]
- id: "aggregator-new"
  call: "0x8da537b4806962951de147880f15d87e9a761a7d"
  data: "0x2f2ff15d084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  is: "0x"
  says: "the timelock can give the aggregator role to a new account"
  for: [justification, action, notes]
- id: "aggregator-drop"
  call: "0x8da537b4806962951de147880f15d87e9a761a7d"
  data: "0xd547741f084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd400000000000000000000000013b3eb34ff65e7f612e195023c8f68dfee610c57"
  from: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  is: "0x"
  says: "and take it from the present one"
  for: [action, notes]
- id: "aggregator-new-other"
  call: "0x8da537b4806962951de147880f15d87e9a761a7d"
  data: "0x2f2ff15d084e94f375e9d647f87f5b2ceffba1e062c70f6009fdbcf80291e803b5c9edd4000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xec2b7c3e"
  says: "another account cannot"
  for: [notes]
- id: "proposer"
  call: "0xec607225abc934ba2c1f887ae6b5805003a207df"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x701e55ccf6ba23706cdff5db26e30c72f5d59eff"]
  is: true
  says: "the multisig 0x701e55cc is the timelock's proposer"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled: rollup 1 is ALGateway type, verified via gateway route 0x0100000e to SP1 v6.1.0 Groth16 on BN254, unfrozen; onlyRole aggregator; timelock holds freeze and add roles"
  claims: "176e857a22f37ad9aa81647df4b94c4d3826dcb37aca103af2caa668055e964d"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW (02:24, 04:31 rulings): the timelock gives the aggregator role to a new account and drops 0x13b3eb34 by one call each (aggregator-new, aggregator-drop); the notes name its proposer multisig."
  claims: "f725d5862ec0d1c7c76bd93e2460999388828c9b444450f0e43a429ed5c5cec8"
related:
- agglayergateway-130efdcb-sp1-proof
---

## What happens

AgglayerManager settles its one rollup's exit roots on pessimistic proofs, checked through AgglayerGateway by SP1's v6.1.0 Groth16 verifier on BN254, which a quantum computer could forge to settle a false exit root. Only its trusted aggregator submits proofs.

## Evidence

- [AgglayerManager](https://etherscan.io/address/0x8da537b4806962951de147880f15d87e9a761a7d#code) sets a rollup's exit root once the gateway accepts its pessimistic proof.
- A [settlement](https://etherscan.io/tx/0xa1cbfaf55f339746f2cecbc07f7853d25d462b1a3cff8e53aaacdc362c794f5e) went through the gateway to SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code), whose route is open.

## Reviewer notes

### Mechanism

verifyPessimisticTrustedAggregator (AgglayerManager.sol 1300-1395) is open only to the trusted aggregator (1307). For a gateway rollup it calls AgglayerGateway.verifyPessimisticProof (1369), which reads the route named by the proof's first four bytes and calls its SP1 verifier (gateway 230-240); then it sets the rollup's local exit root (1387) and updates the global exit root (1392), which the bridge pays withdrawals against. The manager has one rollup, of gateway type; transaction 0xa1cbfaf5 used route 0x0100000e, which points to SP1's v6.1.0 Groth16 verifier over BN254 and is open. With a forged proof the aggregator could settle an exit root the chain never produced; nobody else can submit one. Timelock 0xec607225 (one-hour delay) holds the gateway's freeze and add-route roles and owns the proxy admin. One known operator: LOW.

Rated LOW (exposure rubric, step 3; the census on #5908: a role that one call gives to a new account). The aggregator 0x13b3eb34 is a plain account whose key is public, so its key stops a classical attacker who breaks BN254, not a quantum one. The timelock can give the role to a post-quantum account and revoke this one; its proposer is the multisig 0x701e55cc (2 of 5 ECDSA owners), which could grant the role back. Its keys are a wallet's question (PQ-12); it has only a PQ-19 card. A frozen route stops every settlement, and a post-quantum route needs a proof system that doesn't exist yet.

### Checks

- eth_getCode at block 26,588,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b
- EIP-1967 admin slot at block 26,588,000: 0xa5050ef49e8a3d6adb0bd55c37b8efb05ff619a9
- Sourcify/Blockscout for 0x8da537b4806962951de147880f15d87e9a761a7d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf6b2870f5188fb96cfef87e28ae4fe2d5ac6b83b: verified, name AgglayerManager
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: linked to the verifier by transaction 0xa1cbfaf5 (Xatu traces, then its call tree on an archive node) and the route it used.
- 2026-12-09: rated LOW (step 2): only the trusted aggregator submits, and the timelock that holds the gateway's roles can freeze the route.
- 2026-12-28: LOW kept for another reason: one call gives the aggregator role to a new account. The old action waited for a post-quantum route. The reason and the action name the aggregator, the notes who grants the role (the census's ruling of 04:31 UTC on #5908).
