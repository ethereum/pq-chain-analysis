---
id: feeadapterv2-30ae75ce-rotate-signer-before-migrating
format: 2
title: Dormant Everclear fee adapter needs a fee signer without real code before use
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: the spoke uses another adapter; if the Safe points it here, it can first replace a fee
  signer with real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  name: FeeAdapterV2
  project: everclear
  code: verified
  code_url: https://etherscan.io/address/0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c#code
  copies: 3
  family: 8a8e552b950b9bfda88a59d4b01912e3
  upgradeable: 'no'
  admin: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before pointing the spoke here, make sure the fee signer's account has no real code, or replace it with
  updateFeeSigner.
evidence_level: source
checks:
- id: intent1
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 324
  has: _verifySignature(_sigData, _feeParams.sig);
  says: the newIntent paths (bytes32 receiver) check the fee quote signature
  for:
  - what
- id: intent2
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 379
  has: _verifySignature(_sigData, _feeParams.sig);
  says: the newIntent paths (address receiver, with or without Permit2) check the fee quote signature
  for:
  - what
- id: split
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 171
  has: _verifySignature(_sigData, _sig);
  says: newOrderSplitEvenly checks the fee quote signature
  for:
  - what
- id: order
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 252
  has: _verifySignature(_sigData, _sig);
  says: newOrder checks the fee quote signature
  for:
  - what
- id: bind
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 425
  has: bytes32 _hash = keccak256(abi.encode(_dataHash, msg.sender, address(this), block.chainid));
  says: the quote is bound to the caller, this adapter and the chain
  for:
  - notes
- id: recover
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 430
  has: address _recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(_hash), _signature);
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 431
  - 433
  has: if (_recoveredSigner != feeSigner) {
  says: the recovered address must equal the stored feeSigner, else the call reverts
  for:
  - evidence-1
  - what
- id: zero
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is reported as InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 77
  - 81
  has: function updateFeeSigner(
  says: updateFeeSigner (onlyOwner) replaces the fee signer
  for:
  - action
  - evidence-3
  - justification
- id: setter2
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 409
  - 414
  has: feeSigner = _feeSigner;
  says: _updateFeeSigner writes the new key
  for:
  - action
- id: onlyowner
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: ../../node_modules/@openzeppelin/contracts/access/Ownable.sol
  lines:
  - 63
  - 66
  has: if (owner() != _msgSender()) {
  says: onlyOwner admits only the owner
  for:
  - justification
- id: owner
  call: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: pending
  call: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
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
  call: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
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
- id: spokeref
  call: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  fn: spoke()(address)
  is: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  says: the Everclear spoke this adapter creates intents on
  for:
  - notes
- id: spokepaused
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: paused()(bool)
  is: false
  says: the spoke is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: 0
  says: the adapter holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: 0
  says: the adapter holds no USDC
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: 0
  says: the adapter holds no WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: 0
  says: the adapter holds no USDT
  for:
  - notes
- id: allow-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  - '0xa05a3380889115bf313f1db9d5f335157be4d816'
  is: 0
  says: the adapter has no USDC allowance to the spoke
  for:
  - notes
- id: allow-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  - '0xa05a3380889115bf313f1db9d5f335157be4d816'
  is: 0
  says: the adapter has no WETH allowance to the spoke
  for:
  - notes
- id: allow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  - '0xa05a3380889115bf313f1db9d5f335157be4d816'
  is: 0
  says: the adapter has no USDT allowance to the spoke
  for:
  - notes
- id: later-bytes
  code: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: contract
  bytes: 12779
  says: the later adapter runs other code (12,779 bytes; this one has 12,764)
  for:
  - notes
- id: later-signer
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  fn: feeSigner()(address)
  is: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  says: the later adapter uses the same fee signer
  for:
  - notes
- id: later-owner
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the later adapter has the same owner
  for:
  - notes
- id: v1-signer
  call: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  fn: feeSigner()(address)
  is: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  says: the older FeeAdapter uses the same fee signer
  for:
  - notes
- id: v1-bytes
  code: '0x15a7ca97d1ed168fb34a4055cefa2e2f9bdb6c75'
  is: contract
  bytes: 11835
  says: the older FeeAdapter runs other code (11,835 bytes)
  for:
  - notes
- id: gas
  bytecode: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL takes the remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: team
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/interfaces/common/IEverclearV2.sol
  line: 6
  has: Common interface for EverclearHub and EverclearSpoke
  says: the verified source names Everclear
  for:
  - project
  - what
- id: call-split
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 186
  - 201
  has: (bytes32 _intentId,) = spoke.newIntent(
  says: newOrderSplitEvenly creates its intents with spoke.newIntent
  for:
  - what
- id: call-order
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 260
  has: (bytes32 _intentId,) = spoke.newIntent(
  says: newOrder creates its intents with spoke.newIntent
  for:
  - what
- id: call-intent1
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 332
  has: spoke.newIntent(_destinations, _receiver, _inputAsset, _outputAsset, _amount, _amountOutMin, _ttl, _data);
  says: the newIntent paths (bytes32 receiver) end in spoke.newIntent
  for:
  - what
- id: call-intent2
  source: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 387
  has: spoke.newIntent(_destinations, _receiver, _inputAsset, _outputAsset, _amount, _amountOutMin, _ttl, _data);
  says: the newIntent paths (address receiver) end in spoke.newIntent
  for:
  - what
- id: spoke-impl
  storage: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  says: the spoke runs EverclearSpokeV6 at 0x1b97...caae
  for:
  - notes
- id: spoke-fa
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: feeAdapter()(address)
  is: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  says: the spoke's fee adapter at the block is 0xd018...540e, not this adapter
  for:
  - evidence-2
  - justification
  - what
- id: onlyfa
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/SpokeStorageV6.sol
  lines:
  - 188
  - 191
  has: if (msg.sender != feeAdapter) { revert EverclearSpoke_FeeAdapter_NotAuthorized();
  says: onlyFeeAdapter rejects any caller but the stored feeAdapter
  for:
  - evidence-2
  - justification
  - what
- id: spoke-ni1
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 136
  has: external whenNotPaused onlyFeeAdapter
  says: newIntent (bytes32 receiver) is onlyFeeAdapter
  for:
  - notes
- id: spoke-ni2
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 161
  has: external whenNotPaused onlyFeeAdapter
  says: newIntent (address receiver) is onlyFeeAdapter
  for:
  - notes
- id: notauth1
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: newIntent(uint32[],bytes32,address,bytes32,uint256,uint256,uint48,bytes)
  args:
  - - 8453
  - '0x000000000000000000000000000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda02913'
  - 1000000
  - 0
  - 0
  - 0x
  from: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  reverts_with: '0x29d983fa'
  says: newIntent (bytes32 receiver) called by this adapter reverts EverclearSpoke_FeeAdapter_NotAuthorized
  for:
  - evidence-2
  - justification
  - what
- id: notauth2
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: newIntent(uint32[],address,address,address,uint256,uint256,uint48,bytes)
  args:
  - - 8453
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x833589fcd6edb6e08f4c7c32d4f71b54bda02913'
  - 1000000
  - 0
  - 0
  - 0x
  from: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  reverts_with: '0x29d983fa'
  says: newIntent (address receiver) called by this adapter reverts EverclearSpoke_FeeAdapter_NotAuthorized
  for:
  - evidence-2
  - justification
  - what
- id: errname
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/interfaces/intent/ISpokeStorageV6.sol
  line: 184
  has: error EverclearSpoke_FeeAdapter_NotAuthorized();
  says: the error whose selector is 0x29d983fa
  for:
  - evidence-2
- id: spoke-setfa
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  lines:
  - 112
  - 116
  has: function updateFeeAdapter( address _feeAdapter ) external onlyOwner { feeAdapter = _feeAdapter;
  says: the spoke owner sets the fee adapter with updateFeeAdapter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spoke-owner
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the spoke's owner is the same Safe that owns this adapter
  for:
  - evidence-2
  - what
- id: setfa-safe
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  data: '0x0144a66100000000000000000000000030ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  from: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  is: 0x
  says: updateFeeAdapter(this adapter) sent by the Safe succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setfa-other
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  data: '0x0144a66100000000000000000000000030ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: updateFeeAdapter from another account reverts OwnableUnauthorizedAccount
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
- who: r-30ae75ce, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Everclear FeeAdapterV2 0x30ae75ce. All five intent entry points run _verifySignature: ECDSA.recover
    over a fee quote bound to the caller, this adapter and the chain id must equal the stored feeSigner. OpenZeppelin
    ECDSA reverts on a zero recovery, so under EIP-8151 a feeSigner with real code stops every intent. owner() is
    a Safe 1.3.0 with 2 of 6 signers (0xa02a...74d6), and it can replace the key with updateFeeSigner. feeSigner
    0xd148...81c8 has no code and nonce 0. Dormant at block 26,438,999: the spoke 0xa05a...d816 (EverclearSpokeV6,
    not paused) has feeAdapter 0xd018...540e, and newIntent called from this adapter reverts NotAuthorized. The
    same Safe owns the spoke and can point it here with updateFeeAdapter (simulation succeeds). The adapter holds
    no ETH, USDC, WETH or USDT. INFORMATIONAL PQ-17, liveness: before pointing the spoke here, make sure the fee
    signer has no real code. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified signature checks and pinned reads establish PQ-17: the adapter is dormant, the Safe can reactivate it and rotate feeSigner, and no duplicate is filed."
  claims: "abe916237725e4bb2392b705b5c294caefb3be6869af915acd856dc6b49749c5"
related: []
---

## What happens

Everclear's FeeAdapterV2 creates bridge intents only with a fee quote that its stored feeSigner key signs with ECDSA. Intents through it fail today: the spoke accepts another adapter until its owner, a 2-of-6 Safe, points it here. Then a feeSigner whose account has real code stops them too.

## Evidence

- The [verified source](https://etherscan.io/address/0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c#code) recovers each fee quote with ECDSA, reverts on a zero result and requires the stored feeSigner.
- The [spoke](https://etherscan.io/address/0xa05a3380889115bf313f1db9d5f335157be4d816) has fee adapter 0xd018...540e and rejects newIntent from this adapter; its owner Safe can point it here.
- The [owner Safe](https://etherscan.io/address/0xa02a88f0bbd47045001bd460ad186c30f9a974d6) can replace the key with updateFeeSigner; the signer's account has no code and has sent no transaction.

## Reviewer notes

### Mechanism

All five intent entry points reach _verifySignature (lines 171, 252, 324, 379) and then spoke.newIntent (lines 186, 201, 260, 332, 387). _verifySignature binds the quote hash to msg.sender, this adapter and the chain id (line 425), then ECDSA.recover over the eth-signed hash (line 430) must equal the stored feeSigner (lines 431-433). OpenZeppelin's ECDSA reverts on a zero recovery, so under EIP-8151 a feeSigner with real code makes every quote fail. The owner-only updateFeeSigner (lines 77-81) writes a new key. State at block 26,438,999: the spoke 0xa05a...d816 (EverclearSpokeV6, not paused) has feeAdapter 0xd018...540e; its newIntent overloads are onlyFeeAdapter, and a call from this adapter reverts EverclearSpoke_FeeAdapter_NotAuthorized (0x29d983fa), so every intent through this adapter fails now. The spoke's owner is the same Safe 1.3.0 (2 of 6 owners) that owns this adapter; updateFeeAdapter(this adapter) simulated from the Safe succeeds and from another account reverts. feeSigner is 0xd148...81c8, an account with no code and nonce 0; no ownership transfer of the adapter is pending. The adapter holds no ETH, USDC, WETH or USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only calls ECDSA.recover (line 430).
- Ruled out: a fixed gas amount on the recovery: the STATICCALL passes all remaining gas (GAS then STATICCALL in the runtime code).
- Ruled out: a copy of this code: the spoke's current adapter 0xd018...540e (12,779 bytes) and the older FeeAdapter 0x15a7...6c75 (11,835 bytes) run other code with the same fee signer; each has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
