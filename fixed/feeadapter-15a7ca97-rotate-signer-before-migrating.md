---
id: feeadapter-15a7ca97-rotate-signer-before-migrating
format: 2
title: Dormant older Everclear fee adapter needs a fee signer without real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant until the Safe upgrades the spoke; before that, it can replace a fee signer with real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  name: FeeAdapter
  project: everclear
  code: verified
  code_url: https://etherscan.io/address/0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before restarting this adapter, make sure the fee signer's account has no real code, or replace it with
  updateFeeSigner.
evidence_level: source
checks:
- id: fees1
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 300
  has: _handleFees(_feeParams.fee, msg.value, _inputAsset, _feeParams.deadline, _feeParams.sig);
  says: the newIntent paths with a bytes32 receiver check the fee quote
  for:
  - what
- id: fees2
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 340
  has: _handleFees(_feeParams.fee, msg.value, _inputAsset, _feeParams.deadline, _feeParams.sig);
  says: the newIntent paths with an address receiver (with or without Permit2) check the fee quote
  for:
  - what
- id: fees3
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 164
  has: _handleFees(_fee, msg.value, _params.inputAsset, _deadline, _sig);
  says: newOrderSplitEvenly checks the fee quote
  for:
  - what
- id: fees4
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 243
  has: _handleFees(_fee, msg.value, _asset, _deadline, _sig);
  says: newOrder checks the fee quote
  for:
  - what
- id: verify
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 402
  has: _verifySignature(abi.encode(_tokenFee, _nativeFee, _inputAsset, _deadline), _sig);
  says: _handleFees verifies the signed fee quote
  for:
  - what
- id: recover
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 383
  has: address _recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(_hash), _signature);
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  lines:
  - 384
  - 386
  has: if (_recoveredSigner != feeSigner) {
  says: the recovered address must equal the stored feeSigner, else the call reverts
  for:
  - evidence-1
  - what
- id: zero
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 145
  has: if (signer == address(0)) {
  says: a zero recovery is reported as InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: call1
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 307
  has: spoke.newIntent(_destinations, _receiver, _inputAsset, _outputAsset, _amount, _maxFee, _ttl, _data);
  says: the bytes32-receiver paths end in spoke.newIntent
  for:
  - what
- id: call2
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 347
  has: spoke.newIntent(_destinations, _receiver, _inputAsset, _outputAsset, _amount, _maxFee, _ttl, _data);
  says: the address-receiver paths end in spoke.newIntent
  for:
  - what
- id: call3
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  lines:
  - 178
  - 193
  has: (bytes32 _intentId,) = spoke.newIntent(
  says: newOrderSplitEvenly creates its intents with spoke.newIntent
  for:
  - what
- id: call4
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 250
  has: (bytes32 _intentId,) = spoke.newIntent(
  says: newOrder creates its intents with spoke.newIntent
  for:
  - what
- id: iface1
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/interfaces/intent/IEverclearSpokeV3.sol
  lines:
  - 243
  - 252
  has: uint24 _maxFee,
  says: the spoke's newIntent this adapter calls (bytes32 receiver) takes a uint24 maxFee
  for:
  - what
- id: iface2
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/interfaces/intent/IEverclearSpokeV3.sol
  lines:
  - 267
  - 276
  has: uint24 _maxFee,
  says: the spoke's newIntent this adapter calls (address receiver) takes a uint24 maxFee
  for:
  - what
- id: spokeref
  call: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  fn: spoke()(address)
  is: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  says: the spoke this adapter creates intents on
  for:
  - what
- id: spoke-impl
  storage: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  says: the spoke runs EverclearSpokeV6 at 0x1b97...caae
  for:
  - evidence-2
  - what
- id: nosel1
  selector: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  fn: newIntent(uint32[],bytes32,address,bytes32,uint256,uint24,uint48,bytes)
  absent: true
  says: the spoke's code has no newIntent with a uint24 maxFee and a bytes32 receiver
  for:
  - evidence-2
  - justification
  - what
- id: nosel2
  selector: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  fn: newIntent(uint32[],address,address,address,uint256,uint24,uint48,bytes)
  absent: true
  says: the spoke's code has no newIntent with a uint24 maxFee and an address receiver
  for:
  - evidence-2
  - justification
  - what
- id: v6new
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 127
  - 136
  has: uint256 _amountOutMin,
  says: the spoke's newIntent takes a uint256 amountOutMin, another selector
  for:
  - notes
- id: fail-here
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: newIntent(uint32[],address,address,address,uint256,uint24,uint48,bytes)
  args:
  - - 8453
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x833589fcd6edb6e08f4c7c32d4f71b54bda02913'
  - 1000000
  - 0
  - 0
  - 0x
  from: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  reverts: true
  says: the call this adapter makes reverts on the spoke
  for:
  - evidence-2
  - what
- id: fail-fa
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: newIntent(uint32[],address,address,address,uint256,uint24,uint48,bytes)
  args:
  - - 8453
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x833589fcd6edb6e08f4c7c32d4f71b54bda02913'
  - 1000000
  - 0
  - 0
  - 0x
  from: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  reverts: true
  says: the same call reverts even from the spoke's current fee adapter
  for:
  - evidence-2
  - justification
  - what
- id: fail-fa2
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: newIntent(uint32[],bytes32,address,bytes32,uint256,uint24,uint48,bytes)
  args:
  - - 8453
  - '0x000000000000000000000000000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda02913'
  - 1000000
  - 0
  - 0
  - 0x
  from: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  reverts: true
  says: the bytes32-receiver call reverts even from the spoke's current fee adapter
  for:
  - justification
  - what
- id: spoke-fa
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: feeAdapter()(address)
  is: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  says: the spoke's fee adapter at the block is 0xd018...540e
  for:
  - notes
- id: spokepaused
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: paused()(bool)
  is: false
  says: the spoke is not paused
  for:
  - notes
- id: authup
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 746
  - 748
  has: internal override onlyOwner {}
  says: only the spoke's owner can upgrade it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spoke-owner
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the spoke's owner is the Safe that owns this adapter
  for:
  - evidence-2
  - what
- id: upg-safe
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  data: '0x4f1ef2860000000000000000000000001b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  is: 0x
  says: upgradeToAndCall sent by the Safe succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  data: '0x4f1ef2860000000000000000000000001b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeToAndCall from another account reverts OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: setter
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  lines:
  - 75
  - 79
  has: function updateFeeSigner(
  says: updateFeeSigner (onlyOwner) replaces the fee signer
  for:
  - action
  - evidence-3
  - justification
- id: setter2
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/contracts/intent/FeeAdapter.sol
  line: 373
  has: feeSigner = _feeSigner;
  says: _updateFeeSigner writes the new key
  for:
  - action
- id: onlyowner
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: ../../node_modules/@openzeppelin/contracts/access/Ownable.sol
  lines:
  - 64
  - 66
  has: if (owner() != _msgSender()) {
  says: onlyOwner admits only the owner
  for:
  - justification
- id: owner
  call: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: pending
  call: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: safever
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: safethr
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - justification
  - what
- id: safeowners
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: getOwners()(address[])
  is:
  - '0xd976faaa19135db4b846e43ddaaa9c66db842b7b'
  - '0x2eed1440842990fa61f0c396f981375fa6004131'
  - '0x9b903ae440cb1f01c342466d6db6b57a5bf98c3f'
  - '0x7fb1b8d2c4a8186426fb12a4ae483f0093ed2315'
  - '0x5d334979c6f565b9646975aedd2358d01f3db4c1'
  - '0xbc8988c7a4b77c1d6df7546bd876ea4d42df0837'
  says: the Safe has 6 owners
  for:
  - what
- id: safecopy
  storage: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  slot: '0x0'
  is: '0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the owner runs the Safe 1.3.0 singleton
  for:
  - what
- id: signer
  call: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  fn: feeSigner()(address)
  is: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  says: the fee signer at the block
  for:
  - action
  - evidence-3
  - what
- id: signercode
  code: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  is: empty
  says: the fee signer's account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: signernonce
  nonce: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  is: 0
  says: the fee signer's account has sent no transaction
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  is: 0
  says: the adapter holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  is: 2682
  says: the adapter holds 2,682 USDC base units (0.002682 USDC)
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  is: 0
  says: the adapter holds no WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  is: 0
  says: the adapter holds no USDT
  for:
  - notes
- id: gas
  bytecode: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL takes the remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: team
  source: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  file: src/interfaces/common/IEverclear.sol
  line: 6
  has: Common interface for EverclearHub and EverclearSpoke
  says: the verified source names Everclear
  for:
  - project
  - what
- id: v2-bytes
  code: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: contract
  bytes: 12764
  says: FeeAdapterV2 0x30ae...625c runs other code (12,764 bytes)
  for:
  - notes
- id: fa-bytes
  code: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: contract
  bytes: 12779
  says: the spoke's current adapter runs other code (12,779 bytes)
  for:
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
- who: r-15a7ca97, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Everclear FeeAdapter 0x15a7...6c75. All five intent entry points call _handleFees. It runs ECDSA.recover
    on a fee quote and requires the result to equal the stored feeSigner 0xd148...81c8, which has no code and nonce
    0. OpenZeppelin ECDSA reverts on a zero recovery, so a feeSigner with real code would stop every intent. The
    owner, Safe 1.3.0 0xa02a...74d6 (2 of 6), can replace the key with updateFeeSigner. Dormant at block 26,438,999:
    the adapter calls spoke.newIntent with a uint24 maxFee. The spoke 0xa05a...d816 runs EverclearSpokeV6 0x1b97...caae,
    which lacks those selectors, and the call reverts even from the current fee adapter 0xd018...540e. Only the
    same Safe can upgrade the spoke, and the upgrade simulates without revert. The adapter holds no ETH, WETH or
    USDT and 2,682 USDC base units. INFORMATIONAL PQ-17, liveness, dormant. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm ECDSA-only fee quotes, owner-controlled signer rotation, and dormancy reversible by a spoke upgrade; the existing PQ-4 finding concerns forgery, not migration."
  claims: "e16b87023d3c4358053b5c701f8740efdb2f108c3e27411a81d738710ba52f00"
related: []
---

## What happens

Everclear's older FeeAdapter creates bridge intents only with a fee quote that its stored feeSigner key signs with ECDSA. It is dormant: the spoke lacks the intent functions it calls, until its owner, a 2-of-6 Safe, upgrades it. A feeSigner whose account has real code would then stop it too.

## Evidence

- The [verified source](https://etherscan.io/address/0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75#code) recovers each fee quote with ECDSA, reverts on a zero result and requires the stored feeSigner.
- The [spoke](https://etherscan.io/address/0xa05a3380889115bf313f1db9d5f335157be4d816) runs code without the newIntent functions this adapter calls; only its owner Safe can upgrade it.
- The [owner Safe](https://etherscan.io/address/0xa02a88f0bbd47045001bd460ad186c30f9a974d6) can replace the key with updateFeeSigner; the signer's account has no code and has sent no transaction.

## Reviewer notes

### Mechanism

All five intent entry points reach _handleFees (lines 164, 243, 300, 340), which calls _verifySignature over the token fee, native fee, asset and deadline (line 402). _verifySignature recovers the eth-signed hash with ECDSA.recover (line 383) and reverts unless the result equals the stored feeSigner (lines 384-386). OpenZeppelin's ECDSA reverts on a zero recovery, so under EIP-8151 a feeSigner with real code makes every quote fail. The owner-only updateFeeSigner (lines 75-79) writes a new key (line 373). Each path then calls spoke.newIntent with a uint24 maxFee (lines 178, 193, 250, 307, 347). State at block 26,438,999: spoke() is 0xa05a...d816, which runs EverclearSpokeV6 (0x1b97...caae, not paused). Its newIntent functions take a uint256 amountOutMin, the uint24 selectors are absent from its code, and the call reverts even when sent from the spoke's current fee adapter 0xd018...540e. Only the spoke's owner, the same Safe 1.3.0 (2 of 6) that owns this adapter, can upgrade it (onlyOwner _authorizeUpgrade; an upgradeToAndCall from the Safe simulates without revert). The adapter holds no ETH, WETH or USDT and 0.002682 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only calls ECDSA.recover (line 383).
- Ruled out: a fixed gas amount on the recovery: the STATICCALL passes all remaining gas (GAS then STATICCALL in the runtime code).
- Ruled out: closed for good: the spoke that rejects the calls is upgradeable by the live owner Safe, so the path can be reopened.
- Ruled out: a copy of this code: FeeAdapterV2 0x30ae...625c (12,764 bytes) and the spoke's current adapter 0xd018...540e (12,779 bytes) run other code; each has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
