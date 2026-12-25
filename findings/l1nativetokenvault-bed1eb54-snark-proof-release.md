---
id: l1nativetokenvault-bed1eb54-snark-proof-release
format: 2
title: ZKsync's shared vault pays withdrawals proven by forgeable BN254 proofs
status: confirmed
severity: MEDIUM
justification: A forged batch proof drains a chain's share of the vault; ZKsync governance must upgrade to a new proof system.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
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
  usd: 84296000
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point each chain at a post-quantum proof verifier through a chain type manager upgrade before a quantum threat.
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
  note: "tools/verify_card.py, another model, from --prepare: bridgeMint pays only via router and nullifier after a message proof against a batch the diamond proved with s.verifier.verify (Executor 296); DualVerifier legs each make a 0x08 call"
  claims: "e00d64cbbfc661cb6fe77ff73181618cb1121be5b86ef84eed6a3cd69ccc3c47"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a note was added: at block 26,700,000 chain 324 names verifier 0xab9048c5, which wants both of its proofs; both reads re-ran, and the rest of the card is unchanged."
  claims: "e5148195dccda698a35b8fa2e43e6c2b6443b8cc707d28bc6784f5343f706deb"
related:
- dualverifier-5d5d33b1-bn254-batch-proof
- eraverifierfflonk-870c0a2b-plonk-fflonk-verifier
- eraverifierplonk-71ef07eb-plonk-fflonk-verifier
checks:
- id: era-now
  call: '0x32400084c286cf3e17e7b677ea9583e60a000324'
  fn: getVerifier()(address)
  at: 26700000
  is: '0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8'
  says: at block 26,700,000 chain 324 checks its batches with verifier 0xab9048c5
  for:
  - notes
- id: era-now-both
  call: '0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8'
  fn: requiredProofSystems(uint8)(uint8)
  args:
  - 0
  at: 26700000
  is: 3
  says: that verifier wants both of its proofs unless the chain switched one off
  for:
  - notes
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
- id: era-diamond
  call: "0x303a465b659cbb0ab36ee643ea362c509eeb5213"
  fn: getZKChain(uint256)(address)
  args: [324]
  is: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  says: the bridgehub names this diamond as chain 324's
  for: [evidence-2, notes]
- id: prove-facet
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: facetAddress(bytes4)(address)
  args: ["0x9271e450"]
  is: "0x826729003e0b35c5343eb5bd19277b86ba2e7710"
  says: the Executor facet answers proveBatchesSharedBridge on chain 324's diamond
  for: [evidence-2, notes]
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
- id: verifier
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: getVerifier()(address)
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: chain 324's diamond checks proofs with this dual verifier
  for: [what, evidence-2]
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
- id: slot-verifier
  storage: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  slot: "0xa"
  is: "0x0000000000000000000000005d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: slot 10 holds the verifier getVerifier returns, so the documented layout holds here
  for: [notes]
- id: slot-chainid
  storage: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  slot: "0x28"
  is: "0x0000000000000000000000000000000000000000000000000000000000000144"
  says: slot 40 holds chain id 324
  for: [notes]
- id: slot-vault
  storage: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  slot: "0x3d"
  is: "0x000000000000000000000000bed1eb542f9a5aa6419ff3deb921a372681111f6"
  says: slot 61 holds this vault, as the layout says
  for: [notes]
- id: priority-state
  storage: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  slot: "0x3f"
  is: "0x00000000000000000000e220059bba4684bf2cf0b9e6e5a9df94d9fb90e90000"
  says: priority mode is neither allowed nor active on chain 324 (both flag bytes zero)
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
- id: era-eth-balance
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: chainBalance(uint256,bytes32)(uint256)
  args: [324, "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"]
  is: "35717978880972240822055"
  says: chain 324's recorded ETH balance, 35,717.98 ETH
  for: [evidence-3]
- id: eth-asset
  call: "0xbed1eb542f9a5aa6419ff3deb921a372681111f6"
  fn: BASE_TOKEN_ASSET_ID()(bytes32)
  is: "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"
  says: the asset id of ETH in the vault
  for: [evidence-3]
- id: ctm
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: getChainTypeManager()(address)
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: chain 324's chain type manager, which pushes upgrades that can set a new verifier
  for: [action, justification]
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
---

## What happens

This vault holds ZKsync chains' ETH and tokens and pays a withdrawal proven against a batch its chain executed. Chain 324 executes a batch only after a BN254 SNARK proof. With the setup secret a quantum computer recovers and a validator's key, a false batch withdraws up to that chain's balance.

## Evidence

- [bridgeMint](https://etherscan.io/address/0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68#code) pays only for the asset router, which acts only for the [nullifier](https://etherscan.io/address/0x39a847748adfbb3a9de4a401a0f1d90eced3e669#code) once a message proof against a settled batch passes.
- Chain 324's [diamond](https://etherscan.io/address/0x32400084c286cf3e17e7b677ea9583e60a000324) proves a batch only when its [verifier](https://etherscan.io/address/0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711#code) accepts; both legs end in a BN254 pairing call.
- The [asset tracker](https://etherscan.io/address/0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f#code) stops a chain's withdrawals at its recorded balance; chain 324's recorded ETH balance is 35,718.

## Reviewer notes

### Mechanism

A withdrawal from a ZKsync chain is finalized on L1Nullifier (proxy 0xd7f9f541, implementation 0x39a84774): _finalizeDeposit marks it used, _verifyWithdrawal proves the L2 message with MESSAGE_ROOT.proveL2MessageInclusionShared (lines 552-560, require at 560), then calls L1AssetRouter.finalizeDeposit (line 453). The router (proxy 0x8829ad80, implementation 0x9a6a547a) accepts only the nullifier (line 302) and calls this vault's bridgeMint (onlyAssetRouter, NativeTokenVaultBase line 201). For a token native to L1, _bridgeMintNativeToken debits the chain through L1AssetTracker (L1NativeTokenVault line 329), which reverts above the chain's recorded balance (AssetTrackerBase lines 123-124), then pays from the vault (line 251). The batch roots the message proof uses come from chains' diamonds; chain 324's Executor facet (0x82672900) proves a batch only if s.verifier.verify passes (line 296), and only a validator submits (line 241, onlyValidatorOrPriorityMode). In priority mode one permissionless validator proves instead (ZKChainBase lines 94-95); the chain admin must allow that mode first, and at the block both of its flags at slot 63 are zero, a layout confirmed by slots 10, 40 and 61. The tokens are users' deposits, which the vault pulls from depositors (NativeTokenVaultBase line 504). Its verifier 0x5d5d33b1 routes to an fflonk (0x870c0a2b) or PLONK (0x71ef07eb) verifier, each ending in one staticcall to precompile 0x08. A quantum computer that derives the trapdoor from the fixed setup points, and the key of a validator (a pre-quantum account), proves a false batch carrying a withdrawal, and the vault pays it up to that chain's balance. The fix is a chain type manager upgrade, owned by ZKsync's governance contract 0xe30dca30, that sets a post-quantum verifier; that also needs a new prover, so it is an upgrade, not a setting. Against a classical attacker who breaks BN254 but not secp256k1, a validator's ECDSA key remains a second barrier while priority mode is off.

### Checks

- Every read is at block 26,628,000: implementation slots, router and nullifier wiring, chain 324's diamond, prove facet and verifier legs with their 0x08 bytes, priority-mode slots, chain 324's ETH balance, and the owners.
- Ruled out as the holder: chain 324's diamond holds $30 and the legacy ERC20 bridge 0x57891966 holds $9 at the block.
- Since this block chain 324 moved to verifier 0xab9048c5, which also wants a hash-based proof (its own card).
- Not read: the recorded balances of tokens other than ETH, and the verifiers of ZK chains other than 324.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifier itself is carded.
- 2026-12-14: confirmed on #2632: priority mode read at the block, the deposit path checked for whose, and Evidence 3 narrowed to the checked balance; rating MEDIUM as the lead ruled on #2599.
- 2026-12-25: note added that chain 324 now needs two proofs (#5321).
