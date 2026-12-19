---
id: transferswapper-5b90f0d4-rotate-signer-before-migrating
format: 2
title: 'TransferSwapper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Transfers are shut at the block (no adapter takes them). The owner can add one; then a signer with code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  name: TransferSwapper
  code: verified
  code_url: https://etherscan.io/address/0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/SigVerifier.sol
  line: 30
  has: address _signer = _hash.recover(_feeSig);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/SigVerifier.sol
  line: 31
  has: require(_signer == signer, "invalid signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/SigVerifier.sol
  line: 23
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: signer()(address)
  is: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
  says: The signer it keeps in storage is 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043 at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: verify-cross
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/TransferSwapper.sol
  line: 214
  has: _verifyFee(_desc, _amountIn, srcToken);
  says: the signature is checked in _transfer, which runs only for a cross-chain transfer
  for:
  - what
  - evidence-1
  - notes
- id: bridge-call
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/TransferSwapper.sol
  lines:
  - 219
  - 222
  has: 'IBridgeAdapter bridge = bridges[keccak256(bytes(_desc.bridgeProvider))];'
  says: the transfer then calls the bridge adapter registered for the provider the caller names
  for:
  - what
  - evidence-1
  - notes
- id: provider-condition
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/TransferSwapper.sol
  line: 143
  has: require(_desc.dstChainId == uint64(block.chainid) || address(bridge) != address(0), "unsupported bridge");
  says: a cross-chain transfer reverts unless its provider has an adapter
  for:
  - what
  - notes
- id: cbridge-adapter
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: bridges(bytes32)(address)
  args:
  - '0x87d218bfcd262745694c36930f68b5dd697460f1af499de15378f8ddddb1d74f'
  is: '0x0136f1579ad5baf0154f2aa1e6c278d27341111a'
  says: the cbridge provider's adapter at the block
  for:
  - evidence-2
  - notes
- id: anyswap-adapter
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: bridges(bytes32)(address)
  args:
  - '0x0fa844990b1946950bea5ad398f0f3ff9098c083c22821cb817f8fd22d15e04a'
  is: '0x90bca60c3f2789101aa59f8173488fe1c2620eb5'
  says: the anyswap provider's adapter at the block
  for:
  - evidence-2
  - notes
- id: stargate-adapter
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: bridges(bytes32)(address)
  args:
  - '0x6ba4f45f593ebc3b0035188aa4ba0c82f39a70f583863862aab89e6ae77de4d9'
  is: '0x9a49f2f31c469057e6b397023864134833f0df37'
  says: the stargate provider's adapter at the block
  for:
  - evidence-2
  - notes
- id: across-adapter
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: bridges(bytes32)(address)
  args:
  - '0x72586f379621e0a09286464fa4f6cfa1a201b0834aa94eb8f17feece751f0bd7'
  is: '0x8d51dcf6ee1d384e1976baf417922409229c294f'
  says: the across provider's adapter at the block
  for:
  - evidence-2
  - notes
- id: cbridge-refuses
  call: '0x0136f1579ad5baf0154f2aa1e6c278d27341111a'
  fn: bridge(uint64,address,uint256,address,bytes,bytes)(bytes)
  args:
  - 10
  - '0x00000000000000000000000000000000000c0ffe'
  - 1
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x'
  - '0x'
  from: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  reverts_with: caller is not main contract
  says: the cbridge adapter refuses a call from this contract
  for:
  - what
  - evidence-2
  - notes
- id: anyswap-refuses
  call: '0x90bca60c3f2789101aa59f8173488fe1c2620eb5'
  fn: bridge(uint64,address,uint256,address,bytes,bytes)(bytes)
  args:
  - 10
  - '0x00000000000000000000000000000000000c0ffe'
  - 1
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x'
  - '0x'
  from: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  reverts_with: caller is not main contract
  says: the anyswap adapter refuses a call from this contract
  for:
  - what
  - evidence-2
  - notes
- id: stargate-refuses
  call: '0x9a49f2f31c469057e6b397023864134833f0df37'
  fn: bridge(uint64,address,uint256,address,bytes,bytes)(bytes)
  args:
  - 10
  - '0x00000000000000000000000000000000000c0ffe'
  - 1
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x'
  - '0x'
  from: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  reverts_with: caller is not main contract
  says: the stargate adapter refuses a call from this contract
  for:
  - what
  - evidence-2
  - notes
- id: main-contract
  source: '0x0136f1579ad5baf0154f2aa1e6c278d27341111a'
  file: contracts/bridges/CBridgeAdapter.sol
  line: 23
  has: require(msg.sender == mainContract, "caller is not main contract");
  says: the cbridge adapter accepts calls only from its main contract
  for:
  - evidence-2
  - notes
- id: main-is-other
  call: '0x0136f1579ad5baf0154f2aa1e6c278d27341111a'
  fn: mainContract()(address)
  is: '0xceca0a7c061ae03548349ce6efeff0995b0abbc3'
  says: the cbridge adapter's main contract is another TransferSwapper
  for:
  - evidence-2
  - notes
- id: across-pool
  call: '0x8d51dcf6ee1d384e1976baf417922409229c294f'
  fn: spokePool()(address)
  is: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  says: the across adapter deposits into this pool
  for:
  - evidence-2
  - notes
- id: route-condition
  source: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  file: contracts/SpokePool.sol
  line: 255
  has: require(enabledDepositRoutes[originToken][destinationChainId], "Disabled route");
  says: a deposit reverts unless its token and destination route is enabled
  for:
  - what
  - evidence-2
  - notes
- id: route-weth-op
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 10
  is: false
  says: the WETH route to Optimism is disabled at the block
  for:
  - evidence-2
  - notes
- id: route-weth-arb
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 42161
  is: false
  says: the WETH route to Arbitrum is disabled at the block
  for:
  - evidence-2
  - notes
- id: route-usdc-op
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 10
  is: false
  says: the USDC route to Optimism is disabled at the block
  for:
  - evidence-2
  - notes
- id: route-usdc-arb
  call: '0x4d9079bb4165aeb4084c526a32695dcfd2f77381'
  fn: enabledDepositRoutes(address,uint256)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 42161
  is: false
  says: the USDC route to Arbitrum is disabled at the block
  for:
  - evidence-2
  - notes
- id: bridges-setter
  source: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  file: contracts/BridgeRegistry.sol
  lines:
  - 18
  - 21
  has: function setSupportedBridges( string[] calldata _bridgeProviders, address[] calldata _bridgeAdapters ) external onlyOwner {
  says: the owner can register any adapter for any provider
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner
  call: '0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5'
  fn: owner()(address)
  is: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  min: 1
  says: the owner's account has sent transactions, so it can register a working adapter
  for:
  - what
  - action
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The source settles every claim: verifySig (SigVerifier.sol:30-31) recovers and matches the stored signer, and owner-only setSigner (line 23) replaces it. The node shows the signer has no code."
  claims: "455cbe81df5d0f34bb848b51f4924bbfbae8e0a3275748a825d02c9714da04b6"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (SigVerifier.sol:30-31) accepts only the stored code-less signer, owner-only setSigner (line 23) replaces it; node shows three adapters refuse this caller and across routes disabled"
  claims: "268900a2c658b352105770760a5efb85e87118dfe1d86ada11bed29822c1b216"
related: []
---

## What happens

TransferSwapper checks the stored signer's ECDSA signature on cross-chain transfers, but these are shut at the block: none of its registered bridge adapters accepts them. The owner can register a working adapter; then a signer with real code breaks them. The signer can be replaced first.

## Evidence

- [verifySig](https://etherscan.io/address/0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5#code) runs only for a cross-chain transfer and accepts only the stored signer; the transfer then calls the named provider's adapter.
- Three adapters accept only another contract as caller, and the [across adapter's pool](https://etherscan.io/address/0x4d9079bb4165aeb4084c526a32695dcfd2f77381#code) has its WETH and USDC routes disabled at the block.
- [setSupportedBridges and setSigner](https://etherscan.io/address/0x5b90f0d4d6ca7fa63daf4f702a83d9f2010222e5#code) change the adapters and the signer; only the owner, an account without code that has sent transactions, can call them.

## Reviewer notes

### Mechanism

verifySig (contracts/SigVerifier.sol, line 29) recovers a signer on line 30 and tests it on line 31 against the signer it keeps in storage (signer() returns 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SigVerifier.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _verifyFee (contracts/TransferSwapper.sol, line 214) runs only for a cross-chain transfer, which needs a registered adapter (line 143) and then calls it (lines 219-222). Of the four providers its two SupportedBridgesUpdated events register, cbridge, anyswap and stargate have adapters that revert with "caller is not main contract" for this contract (their main contract is 0xceca0a7c061ae03548349ce6efeff0995b0abbc3), and the across adapter deposits into the pool 0x4d9079bb4165aeb4084c526a32695dcfd2f77381, which reverts on a disabled route (SpokePool.sol, line 255); its WETH and USDC routes to Optimism and Arbitrum are disabled at the block. The owner 0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628, an account without code that has sent transactions, can register a working adapter with setSupportedBridges (contracts/BridgeRegistry.sol, lines 18-21). The path is not closed for good.
- Ruled out: No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the bridge adapters that refuse its transfers and the owner's way to register a working one; migration notice and rating stand.
