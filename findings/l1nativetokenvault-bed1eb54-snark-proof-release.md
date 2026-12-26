---
id: l1nativetokenvault-bed1eb54-snark-proof-release
format: 2
title: ZKsync's shared vault pays withdrawals proven by forgeable BN254 proofs
status: confirmed
severity: MEDIUM
justification: "Forged proofs and operator keys drain four chains; Era also needs four Safe keys. Governance must upgrade the verifiers."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbed1eb542f9a5aa6419ff3deb921a372681111f6"
  name: "L1NativeTokenVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbed1eb542f9a5aa6419ff3deb921a372681111f6#code
  proxy_of: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc2a36181fb524a6befe639afed37a67e77d62cf1"
value:
  usd: 87973590
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point each chain at a post-quantum proof verifier through a chain type manager upgrade before a quantum threat.
evidence_level: executed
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
  note: "tools/verify_card.py, another model, from --prepare: bridgeMint pays only via router and nullifier after a message proof against a batch the diamond proved with s.verifier.verify (Executor 296); DualVerifier legs each make a 0x08 call"
  claims: "e00d64cbbfc661cb6fe77ff73181618cb1121be5b86ef84eed6a3cd69ccc3c47"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a note was added: at block 26,700,000 chain 324 names verifier 0xab9048c5, which wants both of its proofs; both reads re-ran, and the rest of the card is unchanged."
  claims: "e5148195dccda698a35b8fa2e43e6c2b6443b8cc707d28bc6784f5343f706deb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. My fork runs gave the same: forged proofs and operator keys paid out chains 325, 388 and 2741, the last only with a member's approval. Sophon has no validator; Era wants a second, hash-based proof."
  claims: "52b2dd6e92252af8391021df81baf615663d4e5d2f380b3e7b1db2b477e2dc2a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The quoter pays 1,261 USDC for all the vault's GRVT. Same amount as the balance check; the pool is the factory's for that pair and fee. Rest unchanged since my last reading."
  claims: "78fdfc50ca4b9572ad70958909eae514da56686206a2a5bcb0d65cd30d852b68"
related:
- dualverifier-5d5d33b1-bn254-batch-proof
- eraverifierfflonk-870c0a2b-plonk-fflonk-verifier
- eraverifierplonk-71ef07eb-plonk-fflonk-verifier
- eramultiproofverifier-ab9048c5-bn254-batch-proof
checks:
- id: mint-guard
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/bridge/ntv/NativeTokenVaultBase.sol
  line: 201
  has: ") external payable override requireZeroValue(msg.value) onlyAssetRouter whenNotPaused {"
  says: bridgeMint, which pays a withdrawal out of the vault, runs only for the asset router
  for: [what, evidence-1, notes]
- id: pay-out
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/bridge/ntv/NativeTokenVaultBase.sol
  lines: [250, 251]
  has: _withdrawFunds(_assetId, receiver, token, amount);
  says: a withdrawal of a token held here is paid from the vault's own balance
  for: [what, notes]
- id: router
  call: "0xbed1eb542f9a5aa6419ff3deb921a372681111f6"
  fn: ASSET_ROUTER()(address)
  is: "0x8829ad80e425c646dab305381ff105169feece56"
  says: the vault's asset router
  for: [evidence-1, notes]
- id: router-impl
  storage: "0x8829ad80e425c646dab305381ff105169feece56"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000009a6a547a16d12743b0647896352d98de708471ac"
  says: the asset router runs the implementation whose source is cited
  for: [notes]
- id: router-nullifier
  call: "0x8829ad80e425c646dab305381ff105169feece56"
  fn: L1_NULLIFIER()(address)
  is: "0xd7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb"
  says: the asset router's nullifier
  for: [evidence-1, notes]
- id: router-only-nullifier
  source: "0x9a6a547a16d12743b0647896352d98de708471ac"
  file: contracts/bridge/asset-router/L1AssetRouter.sol
  line: 302
  has: ") public payable override onlyNullifier {"
  says: the asset router finalizes a withdrawal only when the nullifier calls it
  for: [evidence-1, notes]
- id: nullifier-impl
  storage: "0xd7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000039a847748adfbb3a9de4a401a0f1d90eced3e669"
  says: the nullifier runs the implementation whose source is cited
  for: [notes]
- id: nullifier-proof
  source: "0x39a847748adfbb3a9de4a401a0f1d90eced3e669"
  file: contracts/bridge/L1Nullifier.sol
  lines: [552, 560]
  has: "require(success, InvalidProof());"
  says: the nullifier accepts a withdrawal only with a proof that the message sits in a settled batch of its chain
  for: [what, evidence-1, notes]
- id: prove-verify
  source: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 296
  has: bool successVerifyProof = s.verifier.verify(proofPublicInput, _proof);
  says: a batch is proven only when the diamond's verifier accepts the proof
  for: [what, evidence-2, notes]
- id: prove-guard
  source: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  file: contracts/state-transition/chain-deps/facets/Executor.sol
  line: 241
  has: onlyValidatorOrPriorityMode
  says: only a validator submits proofs, unless the chain is in priority mode
  for: [notes]
- id: fflonk-leg
  call: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  fn: FFLONK_VERIFIER()(address)
  is: "0x870c0a2bd4f253dd867b2239a0d8d86f87d64128"
  says: the dual verifier's fflonk leg
  for: [evidence-2]
- id: plonk-leg
  call: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  fn: PLONK_VERIFIER()(address)
  is: "0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001"
  says: the dual verifier's PLONK leg
  for: [evidence-2]
- id: fflonk-pairing
  bytecode: "0x870c0a2bd4f253dd867b2239a0d8d86f87d64128"
  has: "60085afa"
  says: the fflonk leg calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: plonk-pairing
  bytecode: "0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001"
  has: "60085afa"
  says: the PLONK leg calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: priority-gate
  source: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  file: contracts/state-transition/chain-deps/facets/ZKChainBase.sol
  lines: [94, 95]
  has: require(msg.sender == priorityModeInfo.permissionlessValidator, Unauthorized(msg.sender));
  says: in priority mode, the one permissionless validator proves instead of the validators
  for: [notes]
- id: priority-allow
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/state-transition/chain-interfaces/IAdmin.sol
  lines: [74, 75]
  has: 1. The Chain Admin has explicitly enabled the Priority Mode feature.
  says: priority mode can be activated only after the chain admin has allowed it
  for: [notes]
- id: priority-slot
  source: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  file: contracts/state-transition/chain-deps/ZKChainStorage.sol
  line: 248
  has: "/// @dev STORAGE SLOT: 63-64"
  says: the diamond keeps the priority-mode flags at storage slot 63
  for: [notes]
- id: deposit
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/bridge/ntv/NativeTokenVaultBase.sol
  line: 504
  has: _token.safeTransferFrom(_from, address(this), _amount);
  says: a deposit pulls the token from the depositing user into the vault
  for: [whose]
- id: tracker
  call: "0xbed1eb542f9a5aa6419ff3deb921a372681111f6"
  fn: l1AssetTracker()(address)
  is: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  says: the vault debits withdrawals from this asset tracker
  for: [evidence-3, justification]
- id: tracker-call
  source: "0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68"
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  line: 329
  has: "l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});"
  says: each withdrawal is debited from the source chain's balance before it is paid
  for: [evidence-3, justification]
- id: tracker-impl
  storage: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000027f48ae3cc302b32d174d6e444bd7016da2e2a2f"
  says: the asset tracker runs the implementation whose source is cited
  for: [evidence-3]
- id: tracker-cap
  source: "0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f"
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines: [123, 124]
  has: revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: a withdrawal above the chain's recorded balance reverts
  for: [evidence-3, justification]
- id: ctm-owner
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  fn: owner()(address)
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: ZKsync's governance contract owns the chain type manager
  for: [action, justification]
- id: admin-owner
  call: "0xc2a36181fb524a6befe639afed37a67e77d62cf1"
  fn: owner()(address)
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: the same governance contract owns the vault's proxy admin
  for: [action, upgradeable]
- id: council
  call: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  fn: securityCouncil()(address)
  is: "0x29d2e773a31c07d375c50f0110422832bd044d08"
  says: the governance contract has a security council
  for: [notes]
- id: era-diamond
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: getZKChain(uint256)(address)
  args: [324]
  is: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  says: the bridgehub names this diamond as chain 324's
  for: [what, evidence-3, notes]
- id: era-verifier
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getVerifier()(address)"
  is: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  says: "ZKsync Era checks its batches with this verifier"
  for: [what, evidence-3, justification, notes]
- id: era-both
  call: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  fn: "requiredProofSystems(uint8)(uint8)"
  args: [0]
  is: 3
  says: "it wants both of its proofs, one of them hash-based, unless the chain has switched one off"
  for: [what, evidence-3, justification, notes]
- id: era-off
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "disabledProofSystems()((bool,bool))"
  is: [false, false]
  says: "Era has switched none off"
  for: [notes]
- id: "era-admin"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getAdmin()(address)"
  is: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  says: "Era's admin is this contract"
  for: [what, justification, notes]
- id: "era-admin-owner"
  call: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  fn: "owner()(address)"
  is: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  says: "a Safe owns that admin contract"
  for: [what, justification, notes]
- id: "era-safe-threshold"
  call: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe acts on four signatures"
  for: [what, justification, notes]
- id: "era-safe-switches"
  call: "0x2cf3bd6a9056b39999f3883955e183f655345063"
  data: "0x69340beb000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000032400084c286cf3e17e7b677ea9583e60a000324000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044f4560a660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e4943346848c4867f81dfb37c4ca9c5715a7828"
  is: "0x"
  says: "called by the Safe, Era's admin contract switches the Airbender proof off"
  for: [what, justification, notes]
- id: era-eth-balance
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [324, "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"]
  is: "35564430774447750568121"
  says: "chain 324's recorded ETH balance, 35,564.43 ETH"
  for: [evidence-3, notes]
- id: eth-asset
  call: "0xbed1eb542f9a5aa6419ff3deb921a372681111f6"
  fn: BASE_TOKEN_ASSET_ID()(bytes32)
  is: "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"
  says: the asset id of ETH in the vault
  for: [evidence-3]
- id: v388
  call: "0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 388 checks proofs with this dual verifier"
  for: [what, justification, notes]
- id: v50104
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 50104 checks proofs with this dual verifier"
  for: [what, justification, notes]
- id: v2741
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 2741 checks proofs with this dual verifier"
  for: [what, justification, notes, evidence-2]
- id: v325
  call: "0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 325 checks proofs with this dual verifier"
  for: [what, justification, notes]
- id: v232
  call: "0xc29d04a93f893700015138e3e334eb828dac3cef"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 232 checks proofs with this dual verifier"
  for: [what, justification, notes]
- id: sell-grvt
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0xad29f2723fcdbcf665f210f25e06f97477e417cf", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", 10000, "24666624485265000000000000", 0]
  at: 26700000
  is: "1260845389"
  says: "Uniswap v3's 1% pool 0xdbea57f758e428c34895fb8eade62d704f4ee844 would pay 1,261 USDC for all of the GRVT"
  for: [notes]
- id: grvt-held
  call: "0xad29f2723fcdbcf665f210f25e06f97477e417cf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbed1eb542f9a5aa6419ff3deb921a372681111f6"]
  is: "24666624485265000000000000"
  says: "the vault holds 24,666,624 GRVT"
  for: [notes]
- id: zkcro-held
  call: "0x28ff2e4dd1b58efeb0fc138602a28d5ae81e44e2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbed1eb542f9a5aa6419ff3deb921a372681111f6"]
  is: "60043097602436298865496110"
  says: "and 60,043,098 zkCRO"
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
  for: [what, justification, notes]
- id: none-prover
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0x60044782a422109ac08a415e44260ad5d3bad63d96ebe1fac0363399642ee3f2"]
  is: 0
  says: "where no account has its prover role"
  for: [what, justification, notes]
- id: none-executor
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 0
  says: "where no account has its executor role"
  for: [what, justification, notes]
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
- id: diamond-2741
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: "getZKChain(uint256)(address)"
  args: [2741]
  is: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  says: "the bridgehub names this diamond as chain 2741's"
  for: [evidence-2, notes]
- id: prove-facet
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x9271e450"]
  is: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  says: "the Executor facet answers proveBatchesSharedBridge on chain 2741's diamond"
  for: [evidence-2, notes]
- id: slot-chainid
  storage: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  slot: "0x28"
  is: "0x0000000000000000000000000000000000000000000000000000000000000ab5"
  says: "slot 40 holds chain id 2741, so the documented layout holds here"
  for: [notes]
- id: priority-state
  storage: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  slot: "0x3f"
  is: "0x00000000000000000000e220059bba4684bf2cf0b9e6e5a9df94d9fb90e90000"
  says: "priority mode is neither allowed nor active on chain 2741 (both flag bytes zero)"
  for: [notes]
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
- id: ctm
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getChainTypeManager()(address)"
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: "chain 2741's chain type manager, which pushes upgrades that can set a new verifier"
  for: [action, justification]
- id: ctm-era
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getChainTypeManager()(address)"
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: "Era has the same one"
  for: [action, justification]
---

## What happens

This vault holds ZKsync chains' ETH and tokens and pays withdrawals from executed batches. Four chains fall to a forged BN254 proof plus forged keys of their operators: $9.5 million. A fifth has no validator. Era, with $78 million, also needs a hash-based proof; four forged Safe keys switch it off.

## Evidence

- [bridgeMint](https://etherscan.io/address/0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68#code) pays only for the asset router, which acts only for the [nullifier](https://etherscan.io/address/0x39a847748adfbb3a9de4a401a0f1d90eced3e669#code) once a message proof against a settled batch passes.
- Chain 2741's [diamond](https://etherscan.io/address/0x2edc71e9991a962c7fe172212d1aa9e50480fbb9) proves a batch only when its [verifier](https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code) accepts; both legs end in a BN254 pairing call.
- ZKsync Era's [verifier](https://etherscan.io/address/0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8#code) also wants a hash-based proof. The [asset tracker](https://etherscan.io/address/0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f#code) records 35,564 ETH for Era; no chain can withdraw more than its own balance.

## Reviewer notes

### Mechanism

A withdrawal from a ZKsync chain is finalized on L1Nullifier (proxy 0xd7f9f541, implementation 0x39a84774): _finalizeDeposit marks it used, _verifyWithdrawal proves the L2 message with MESSAGE_ROOT.proveL2MessageInclusionShared (lines 552-560, require at 560), then calls L1AssetRouter.finalizeDeposit (line 453). The router (proxy 0x8829ad80, implementation 0x9a6a547a) accepts only the nullifier (line 302) and calls this vault's bridgeMint (onlyAssetRouter, NativeTokenVaultBase line 201). For a token native to L1, _bridgeMintNativeToken debits the chain through L1AssetTracker (L1NativeTokenVault line 329), which reverts above the chain's recorded balance (AssetTrackerBase lines 123-124), then pays from the vault (line 251). The batch roots the message proof uses come from chains' diamonds; the Executor facet (0x82672900) proves a batch only if s.verifier.verify passes (line 296), and only a validator submits it (line 241; one permissionless validator in priority mode, which is off on chain 2741). Five chains (388, 50104, 2741, 325, 232) name DualVerifier 0x5d5d33b1, whose two legs both end in the BN254 pairing: one forged proof passes there, but only a chain's own validator can submit it. Chain 2741's batches also need an approval by a member of 0xc62bde55, and chain 50104 has no validator until its admin names one. ZKsync Era names 0xab9048c5, which wants a BN254 proof and a hash-based one. A forged BN254 proof alone moves nothing of Era's until its admin Safe switches the second proof off; that verifier's own card has the path (four forged Safe keys, then 24 hours). The fix is a governance upgrade to a post-quantum verifier, which first needs a new prover.

### Checks

- Every read is at block 26,700,000.
- Executed: with a false message accepted, the vault pays all of chain 2741's recorded ETH and refuses one wei more; the real batches refuse the same withdrawal.
- The vault's value is all it holds. The verifiers' cards count parts of the same money: eramultiproofverifier-ab9048c5 Era's $77,969,378, dualverifier-5d5d33b1 the five chains' $9,572,244. Don't add them up.
- The 16 other chains name eight other verifiers and hold little.
- Unpriced tokens stay out of the value: the vault holds 24.7 million GRVT and 60.0 million zkCRO. Uniswap's pool 0xdbea57f7 would have paid 1,261 USDC for all of the GRVT; other pools aren't counted.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifier itself is carded.
- 2026-12-14: confirmed on #2632: priority mode read at the block, the deposit path checked for whose, and Evidence 3 narrowed to the checked balance; rating MEDIUM as the lead ruled on #2599.
- 2026-12-25: note added that chain 324 now needs two proofs (#5321).
- 2026-12-26: moved to block 26,700,000 for #5394: Era needs two proofs now, so the one-proof path is told for the five chains that still use it.
