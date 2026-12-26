---
id: dualverifier-5d5d33b1-bn254-batch-proof
format: 2
title: Quantum computer could forge the batch proofs this ZKsync verifier accepts
status: confirmed
severity: MEDIUM
justification: A forged proof could release a chain's bridged funds; a governance protocol upgrade can swap the
  verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  name: DualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9572244
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Point every chain that uses this verifier at a hash-based proof verifier through a protocol upgrade of the
  chain type manager.
evidence_level: executed
checks:
- id: route
  source: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  lines:
  - 51
  - 55
  has: uint256 verifierType = _proof[0]; if (verifierType == FFLONK_VERIFICATION_TYPE) { return FFLONK_VERIFIER.verify(_publicInputs,
    _extractProof(_proof)); } else if (verifierType == PLONK_VERIFICATION_TYPE) { return PLONK_VERIFIER.verify(_publicInputs,
    _extractProof(_proof));
  says: verify forwards the proof to the fflonk or the PLONK verifier by its first element
  for:
  - evidence-1
  - what
- id: ffimm
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: FFLONK_VERIFIER()(address)
  is: '0x870c0a2bd4f253dd867b2239a0d8d86f87d64128'
  says: the fflonk verifier, an immutable
  for:
  - evidence-1
- id: plimm
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: PLONK_VERIFIER()(address)
  is: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  says: the PLONK verifier, an immutable
  for:
  - evidence-1
- id: ffpair
  source: '0x870c0a2bd4f253dd867b2239a0d8d86f87d64128'
  file: contracts/state-transition/verifiers/EraVerifierFflonk.sol
  line: 1576
  has: let success := staticcall(gas(), 8, 0x80, mul(12, 0x20), 0x80, 0x20)
  says: the fflonk verifier ends in a call to the BN254 pairing precompile
  for:
  - evidence-1
  - what
- id: plpair
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: the PLONK verifier ends in a call to the BN254 pairing precompile
  for:
  - evidence-1
  - what
- id: plsetup
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  lines:
  - 249
  - 250
  has: // trusted setup g2 elements
  says: the pairing uses G2 points of a trusted setup
  for:
  - what
- id: v388
  call: "0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 388's diamond uses this verifier"
  for: [what, notes]
- id: v50104
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 50104's diamond uses this verifier"
  for: [what, notes]
- id: v2741
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 2741's diamond uses this verifier"
  for: [what, evidence-2, action, justification]
- id: v325
  call: "0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 325's diamond uses this verifier"
  for: [what, notes]
- id: v232
  call: "0xc29d04a93f893700015138e3e334eb828dac3cef"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 232's diamond uses this verifier"
  for: [what, notes]
- id: b388
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [388]
  is: "0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc"
  says: "the Bridgehub lists chain 388's diamond"
  for: [notes]
- id: l388
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "settlementLayer(uint256)(uint256)"
  args: [388]
  is: 1
  says: "chain 388 settles on Ethereum, so its withdrawals are charged to its own balance"
  for: [notes]
- id: b50104
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [50104]
  is: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  says: "the Bridgehub lists chain 50104's diamond"
  for: [notes]
- id: l50104
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "settlementLayer(uint256)(uint256)"
  args: [50104]
  is: 1
  says: "chain 50104 settles on Ethereum, so its withdrawals are charged to its own balance"
  for: [notes]
- id: b2741
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [2741]
  is: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  says: "the Bridgehub lists chain 2741's diamond"
  for: [notes]
- id: l2741
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "settlementLayer(uint256)(uint256)"
  args: [2741]
  is: 1
  says: "chain 2741 settles on Ethereum, so its withdrawals are charged to its own balance"
  for: [notes]
- id: b325
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [325]
  is: "0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e"
  says: "the Bridgehub lists chain 325's diamond"
  for: [notes]
- id: l325
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "settlementLayer(uint256)(uint256)"
  args: [325]
  is: 1
  says: "chain 325 settles on Ethereum, so its withdrawals are charged to its own balance"
  for: [notes]
- id: b232
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [232]
  is: "0xc29d04a93f893700015138e3e334eb828dac3cef"
  says: "the Bridgehub lists chain 232's diamond"
  for: [notes]
- id: l232
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "settlementLayer(uint256)(uint256)"
  args: [232]
  is: 1
  says: "chain 232 settles on Ethereum, so its withdrawals are charged to its own balance"
  for: [notes]
- id: "era-moved"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getVerifier()(address)"
  is: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  says: "chain 324, ZKsync Era, uses another verifier at the block"
  for: [notes]
- id: verifycall
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 296
  has: bool successVerifyProof = s.verifier.verify(proofPublicInput, _proof);
  says: the diamond's executor asks the chain's verifier to check each batch proof
  for:
  - evidence-2
  - justification
  - what
- id: execneedsproof
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 224
  has: if (newTotalBatchesExecuted > s.totalBatchesVerified) {
  says: a batch is executed only after its proof was verified
  for:
  - what
- id: onlyvalidator
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 241
  has: external nonReentrant onlyValidatorOrPriorityMode onlySettlementLayer
  says: proofs are submitted by a validator, or in priority mode by its permissionless validator
  for:
  - what
- id: logsroot
  source: '0x826729003e0b35c5343eb5bd19277b86ba2e7710'
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 108
  has: s.l2LogsRootHashes[currentBatchNumber] = _storedBatch.l2LogsTreeRoot;
  says: an executed batch stores the root of its L2-to-L1 logs, which withdrawals are proven against
  for:
  - what
- id: facetexec
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x9271e450"]
  is: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  says: "proveBatchesSharedBridge runs in this executor facet"
  for: [notes]
- id: batchesnow
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getTotalBatchesExecuted()(uint256)"
  is: 95209
  says: "chain 2741 had executed 95,209 batches at the block"
  for: [evidence-2]
- id: batchesbefore
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getTotalBatchesExecuted()(uint256)"
  at: 26650000
  is: 95043
  says: "and 95,043 at block 26,650,000"
  for: [evidence-2]
- id: ntvwithdraw
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  lines:
  - 328
  - 329
  has: 'function _handleBridgeFromChain(uint256 _chainId, bytes32 _assetId, uint256 _amount) internal override {
    l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain is charged to that chain's balance in the vault
  for:
  - whose
- id: trackerdec
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/L1AssetTracker.sol
  line: 285
  has: _decreaseChainBalance(chainToUpdate, _assetId, _amount);
  says: the tracker lowers the chain's balance on a withdrawal
  for:
  - what
- id: decrease
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines:
  - 123
  - 124
  has: if (chainBalance[_chainId][_assetId] < _amount) { revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: withdrawals from a chain stop at that chain's recorded balance
  for:
  - justification
  - what
  - whose
- id: ntvimpl
  storage: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  says: the shared vault runs this implementation
  for:
  - notes
- id: atimpl
  storage: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  says: the asset tracker runs this implementation
  for:
  - notes
- id: vault
  call: '0x8829ad80e425c646dab305381ff105169feece56'
  fn: nativeTokenVault()(address)
  is: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  says: the shared bridge's vault
  for:
  - notes
- id: tracker
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: l1AssetTracker()(address)
  is: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  says: the vault's asset tracker
  for:
  - notes
- id: ethid
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  says: the asset id of ETH
  for:
  - notes
- id: "chain-eth"
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [2741, "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"]
  is: 3307138927133379558779
  says: "the vault's tracker records 3,307.14 ETH for chain 2741"
  for: [what, justification, notes, whose]
- id: "false-batch-pays"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000004a0000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006407859b3b0000000000000000000000000000000000000000000000000000000000000ab505e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b76090000000000000000000000000000000000000000000000b347c5b4413b8c7d7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000b347c5b4413b8c7d7b"
  override: {"0x5ce9257755391d1509cd4ec1899d3f88a57bb4ad": {"code": "0x5f3560e01c632f67101d1460175760015f5260205ff3005b6101005ff3"}}
  says: "with a false message accepted, all of that ETH is paid; one wei more is refused"
  for: [what, justification, notes]
- id: "real-batch-refused"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000048e23ac1a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "against the real batches the same withdrawal is refused"
  for: [notes]
- id: grvt-usdt
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [325, "0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd"]
  is: 3137700047469
  says: "the tracker records 3,137,700.05 USDT for chain 325"
  for: [notes]
- id: grvt-usdc
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [325, "0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83"]
  is: 320316382440
  says: "and 320,316.38 USDC"
  for: [notes]
- id: timelock-only
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "isValidator(address)(bool)"
  args: ["0x2e5110cf18678ec99818bfaa849b8c881744b776"]
  is: true
  says: "chain 50104 takes batches from this timelock"
  for: [notes]
- id: none-committer
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0x0b60b5d7f7e737e4561eecda7c6a01e19e626c495c26e6f45e5b255f76a20106"]
  is: 0
  says: "where no account has its committer role"
  for: [what, notes]
- id: none-prover
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0x60044782a422109ac08a415e44260ad5d3bad63d96ebe1fac0363399642ee3f2"]
  is: 0
  says: "where no account has its prover role"
  for: [what, notes]
- id: none-executor
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 0
  says: "where no account has its executor role"
  for: [what, notes]
- id: ab-executor
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMember(address,bytes32,uint256)(address)"
  args: ["0x2edc71e9991a962c7fe172212d1aa9e50480fbb9", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  says: "chain 2741's batches are executed through this contract"
  for: [notes]
- id: ab-executors
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x2edc71e9991a962c7fe172212d1aa9e50480fbb9", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 1
  says: "and only through it"
  for: [notes]
- id: ab-threshold
  call: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  fn: "threshold()(uint256)"
  is: 1
  says: "it wants one approval by a member"
  for: [notes]
- id: ab-code
  storage: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c954b4d51031870624f3e779ead14c57249c111d"
  says: "it runs this code"
  for: [notes]
- id: ab-approval
  source: "0xc954b4d51031870624f3e779ead14c57249c111d"
  file: contracts/state-transition/validators/EraMultisigValidator.sol
  line: 164
  has: "if (getApprovals(approvedHash) < threshold) {"
  says: "without that approval a batch is not executed"
  for: [notes]
- id: stopped
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getTotalBatchesExecuted()(uint256)"
  is: 40068
  says: "chain 50104 had executed 40,068 batches at the block"
  for: [notes]
- id: stopped-then
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getTotalBatchesExecuted()(uint256)"
  at: 26535990
  is: 40068
  says: "and already as many at block 26,535,990"
  for: [notes]
- id: "ctm"
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getChainTypeManager()(address)"
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: "chain 2741's manager contract, which pushes upgrades that can set a new verifier"
  for: [action, evidence-3, justification]
- id: ctmowner
  call: '0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c'
  fn: owner()(address)
  is: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  says: the chain type manager's owner
  for:
  - action
  - evidence-3
  - justification
- id: council
  call: '0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3'
  fn: securityCouncil()(address)
  is: '0x29d2e773a31c07d375c50f0110422832bd044d08'
  says: the owner names a security council
  for:
  - notes
- id: ctmimpl
  storage: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000e642b64ac222503573ffbebfbd7bb7f072c99ef7"
  says: "the chain type manager runs this implementation"
  for: [evidence-3]
- id: ctmexec
  source: "0xe642b64ac222503573ffbebfbd7bb7f072c99ef7"
  file: contracts/state-transition/ChainTypeManagerBase.sol
  lines: [528, 529]
  has: "IZKChain(getZKChain(_chainId)).executeUpgrade(_diamondCut);"
  says: "the owner can execute a diamond upgrade on a chain"
  for: [action, evidence-3, justification]
- id: adminexec
  source: '0x9cfa4daedbf2cdabdbff3776ddd741e48380e6f2'
  file: contracts/state-transition/chain-deps/facets/Admin.sol
  lines:
  - 517
  - 518
  has: function executeUpgrade(Diamond.DiamondCutData calldata _diamondCut) external onlyChainTypeManager { _executeDiamondCut(_diamondCut);
  says: the chain applies a diamond cut sent by its chain type manager
  for:
  - action
  - evidence-3
  - justification
- id: facetadmin
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x4dd18bf5"]
  is: "0x9cfa4daedbf2cdabdbff3776ddd741e48380e6f2"
  says: "the admin functions run in this facet"
  for: [notes]
- id: author
  source: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  line: 10
  has: '@author Matter Labs'
  says: the verified source names Matter Labs, the ZKsync team
  for:
  - notes
- id: escrow-router
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: assetRouter()(address)
  is: '0x8829ad80e425c646dab305381ff105169feece56'
  says: The Bridgehub's asset router, which pays out withdrawals from its chains.
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5d5d33b1, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-7): the DualVerifier of four ZK chains (324, 50104, 2741,
    232) ends in a BN254 pairing on a fixed setup; a forged proof from a validator executes a batch whose logs root
    finalizes withdrawals, capped at chain 324''s own 35,429 ETH in the shared vault; the fix is a governance upgrade
    through the chain type manager. Two refuters agree; Claude read the sheet.'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 324, 50104, 2741, 232 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 96,733,130 USD, equal to value.usd"
  claims: "3dee7964ebf3e2367f1bfcd5476585dc09d9e5ef348db2c8f4479cd9905f1d7a"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only chains 388, 50104, 2741, 325, 232 of 22 name it; re-priced they sum to $9,572,245; chain 50104 has no validator but the empty timelock and cannot enter priority mode."
  claims: "92bde913539386b945f51dd6f95279d1205ee2544cc7990faf293b9908e3ea46"
related: []
---

## What happens

Five ZKsync chains execute a batch only with a proof this contract approves, checked with BN254 pairings. With the trusted setup's secret and forged keys of a chain's operators, a quantum attacker passes a false batch and takes the chain's share of a vault: $9.5 million over four. One has stopped.

## Evidence

- [verify](https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code) routes each proof to an fflonk or PLONK verifier fixed at deployment; both end in a BN254 pairing check.
- Chain 2741's [diamond](https://etherscan.io/address/0x2edc71e9991a962c7fe172212d1aa9e50480fbb9) calls this verifier for every batch proof and executed 166 batches in the last 50,000 blocks.
- The [owner](https://etherscan.io/address/0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3) of the chains' type manager, ZKsync's governance, can push an upgrade that gives a chain another verifier.

## Reviewer notes

### Mechanism

DualVerifier.verify reads _proof[0] and forwards the rest to the immutable FFLONK_VERIFIER 0x870c0a2b (type 0) or PLONK_VERIFIER 0x71ef07eb (type 1). Both end in a staticcall to the BN254 pairing precompile 0x08 against hard-coded G2 setup points. Each chain's diamond calls s.verifier.verify in Executor._verifyProof from proveBatchesSharedBridge (onlyValidatorOrPriorityMode); executeBatches needs the batch verified and stores its L2 logs root, against which withdrawals are proven. L1NativeTokenVault._handleBridgeFromChain charges each withdrawal to the chain in L1AssetTracker, which reverts above the chain's recorded balance. The chain type manager 0xc2ee6b6a is owned by 0xe30dca30; its executeUpgrade (onlyOwner) cuts a chain's diamond.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Who uses it: of the Bridgehub's 22 chains, 388, 50104, 2741, 325 and 232 return this address from getVerifier at the block.
- ZKsync Era (chain 324) moved to verifier 0xab9048c5, which also wants a hash-based proof. Its money, 35,564 ETH and tokens, is on eramultiproofverifier-ab9048c5 and no longer here.
- Value, as escrow: what the asset tracker records for the five chains in ETH and priced tokens (chain 2741 $5,159,323, chain 325 $3,454,090, chain 388 $831,977, chain 50104 $100,335, chain 232 $26,519). Unpriced tokens are left out. The cards of its two legs (0x870c0a2b, 0x71ef07eb) and the vault's (0xbed1eb54) count the same money: don't add them up.
- Executed: with a false message accepted, the vault pays all of chain 2741's recorded ETH and refuses one wei more; the real batches refuse the same withdrawal.
- Ruled out: a proof bypass: proveBatchesSharedBridge always calls _verifyProof, and execution requires the batch to be verified (Executor lines 224 and 283).
- A forged proof alone is not enough: only a chain's own validators (or, in priority mode, its permissionless validator) prove batches, so the forger needs such a key too. Chain 2741 needs one more: its batches run through 0xc62bde55, which wants an approval by one of its members.
- Chain 50104 has stopped: its last batch was executed at block 26,535,990, and no account has its committer, prover or executor role, so nothing can be submitted until its admin names one. Its $100,335 stays in the value, since it still names this verifier.
- The owner 0xe30dca30 reports security council 0x29d2e773; its upgrade rules were not read.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $96,733,130.
- 2026-12-26: moved to block 26,700,000 for #5394: ZKsync Era left this verifier, so its share left the value ($96,733,130 to $9,572,244); chains 325 and 388 added.
