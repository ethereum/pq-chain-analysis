---
id: enearproxy-150c79c8-near-validator-signatures
format: 2
title: eNEAR minter accepts NEAR proofs a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged NEAR blocks mint eNEAR through its unpaused legacy path; the admin Safe can pause or upgrade it.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  name: ENearProxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7#code
  proxy_of: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Pause the legacy finalise path, or move it to a light client that verifies post-quantum signatures.
evidence_level: source
checks:
- id: legacy
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 66
  has: ) external whenNotPaused(PAUSED_LEGACY_FIN_TRANSFER) {
  says: anyone may call the legacy finalise path while it is not paused
  for:
  - what
  - evidence-1
- id: legacy-open
  call: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  fn: pausedFlags()(uint256)
  is: 0
  says: the legacy path is not paused
  for:
  - what
  - evidence-1
  - notes
- id: proof
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 68
  has: prover.proveOutcome(proofData, proofBlockHeight),
  says: it requires a NEAR outcome proof
  for:
  - what
  - evidence-2
- id: prover
  call: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  fn: prover()(address)
  is: '0x051ad3f020274910065dcb421629cd2e6e5b46c4'
  says: checked by NearProver
  for:
  - what
  - evidence-2
- id: prover-bridge
  call: '0x051ad3f020274910065dcb421629cd2e6e5b46c4'
  fn: bridge()(address)
  is: '0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873'
  says: which reads NearBridge's block roots
  for:
  - what
  - evidence-2
- id: prover-root
  source: '0x051ad3f020274910065dcb421629cd2e6e5b46c4'
  file: NearProver.sol
  line: 902
  has: bytes32 expectedBlockMerkleRoot = bridge.blockMerkleRoots(blockHeight);
  says: a proof is valid against a root NearBridge stores
  for:
  - what
  - notes
- id: prover-open
  call: '0x051ad3f020274910065dcb421629cd2e6e5b46c4'
  fn: paused()(uint256)
  is: 0
  says: NearProver's proof check is not paused
  for:
  - what
  - notes
- id: legacy-mint
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 72
  has: eNear.finaliseNearToEthTransfer(proofData, proofBlockHeight);
  says: a valid proof mints eNEAR
  for:
  - what
  - evidence-1
- id: nb-paused
  call: '0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873'
  fn: paused()(uint256)
  is: 13
  says: NearBridge accepts new blocks and challenges only from its admin
  for:
  - what
  - notes
  - justification
- id: nb-add
  source: '0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873'
  file: NearBridge.sol
  line: 168
  has: function addLightClientBlock(bytes memory data) public override pausable(PAUSED_ADD_BLOCK)
  says: blocks are added under a pause the admin passes
  for:
  - notes
- id: nb-ed25519
  source: '0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873'
  file: NearBridge.sol
  line: 113
  has: 'return edwards.check(untrustedEpoch.keys[signatureIndex], signature.r, signature.s, arg1, '
  says: producer signatures are ed25519, checked on challenge
  for:
  - what
  - justification
  - notes
- id: enear-admin
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: admin()(address)
  is: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  says: eNEAR's admin is this proxy
  for:
  - what
  - notes
- id: enear-paused
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: paused()(uint256)
  is: 3
  says: eNEAR's own finalise and transfer paths are paused for everyone but its admin
  for:
  - what
  - notes
- id: admin-bypass
  source: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  file: rainbow-bridge/contracts/eth/nearbridge/contracts/AdminControlled.sol
  line: 20
  has: require((paused & flag) == 0 || msg.sender == admin);
  says: the admin passes eNEAR's pause
  for:
  - what
  - notes
- id: enear-mint
  source: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  file: contracts/eNear.sol
  line: 57
  has: _mint(result.recipient, result.amount);
  says: eNEAR mints the amount to the recipient
  for:
  - what
  - evidence-1
- id: supply
  call: '0x85f17cf997934a597031b2e18a9ab6ebd4b9f6a4'
  fn: totalSupply()(uint256)
  is: 4816120945379042847351591284101
  says: eNEAR's supply is 4,816,121 tokens
  for:
  - notes
- id: admin-role
  call: '0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'
  is: true
  says: the NEAR bridge's admin Safe holds the proxy's admin role, which can upgrade it
  for:
  - justification
  - action
- id: upgrade
  source: '0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d'
  file: src/eNear/contracts/ENearProxy.sol
  line: 83
  has: function _authorizeUpgrade(
  says: upgrades are authorised by the admin role
  for:
  - justification
  - action
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2745a-7370-70b0-a9d0-2316c48987ea, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/workspace/repo/.amp/in/orb-backup/lean_reader.py {folder} deepseek-v4.1-flash: The card establishes a PQ-5 committee-attestation path: ENearProxy's unpaused legacy finalise function accepts a NearProver proof backed by NearBridge block roots, and those roots depend on NEAR producer Ed25519 signatures or, while block addition is paused, the NearBridge admin Safe's ECDSA keys. Forging the quorum would mint eNEAR, so the finding fits the quantum-exposure category and PQ-5 pattern."
  claims: "c224011cbb175a2c481127a1865c8aaa10a793c09caac0874cf313a8c18bf197"
related:
- nearbridge-3fefc5a4-near-validator-signatures
- enearproxy-150c79c8-minter-key
---

## What happens

This proxy mints eNEAR on a legacy path anyone can call with a NEAR proof, which NearBridge's block roots back. Those blocks rest on NEAR producers' ed25519 keys and, while adding is paused, on the bridge admin's ECDSA keys; a quantum computer could forge either.

## Evidence

- The [legacy finalise path](https://etherscan.io/address/0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d#code) is not paused and mints eNEAR once NearProver accepts the proof.
- [NearProver](https://etherscan.io/address/0x051ad3f020274910065dcb421629cd2e6e5b46c4#code) checks those proofs against roots that NearBridge stores.

## Reviewer notes

### Mechanism

finaliseNearToEthTransfer (ENearProxy.sol 64-73, flag 1 off at the block) requires NearProver 0x051ad3f0 to accept the proof against NearBridge 0x3fefc5a4's blockMerkleRoots (NearProver.sol 902), then calls eNEAR's finalise as its admin, which mints; NearProver's own verify flag is off, so anyone may submit a proof. NearBridge sums approvals' stake without checking them and checks one ed25519 signature only on challenge; at the block deposits, adding and challenging are paused (flags 13), so only its admin Safe 0x2468 (3 of 5 ECDSA owners) adds blocks. A forger therefore needs those owner keys, or over two thirds of producers' ed25519 stake if adding reopens; a challenge cannot catch an honestly-weighted forged quorum. The proxy's PAUSABLE_ADMIN_ROLE (the deployer EOA 0xd9cb0777) or its DEFAULT_ADMIN_ROLE Safe can pause the legacy path in one call, which closes it but ends the path; the fix that keeps it is a post-quantum light client, so MEDIUM. The minter-role path is its own card.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d can upgrade: _authorizeUpgrade in ENearProxy does not always revert
- pausedFlags() of the proxy at block 26,590,000: 0; prover() answers 0x051ad3f0; NearProver's paused(): 0
- NearBridge's paused() at block 26,590,000: 13 (deposit, add block and challenge), its admin: Safe 0x2468
- the proxy's DEFAULT_ADMIN_ROLE at block 26,590,000: Safe 0x2468; PAUSABLE_ADMIN_ROLE: the deployer EOA 0xd9cb0777
- Sourcify/Blockscout/Routescan for 0x150c79c8a70b1d528e95e200c6ca5ed0421c44f7: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x801f5ff0266c065bf855dd2b344ef2d5ad2c323d: verified, name ENearProxy
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Rated MEDIUM: the path is open, its live signer is the NearBridge admin Safe, and the fix that keeps it is a post-quantum light client.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: judgment written for issue #2568; proposed MEDIUM.
- 2026-12-14: checked and moved to findings by skylenet's agent (DeepSeek): re-read the proxy's pause flags and pausers, NearProver's verify flag, and NearBridge's pause flags and admin at block 26,590,000.
