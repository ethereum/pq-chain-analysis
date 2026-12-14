---
id: feeadapterv2-d0185bfb-rotate-signer-before-migrating
format: 2
title: Everclear fee adapter needs a fee signer without real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing fails until the fee signer's account takes real code; the owner Safe can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  name: FeeAdapterV2
  project: everclear
  code: verified
  code_url: https://etherscan.io/address/0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the fee signer with updateFeeSigner from the owner Safe before that key's account takes real code.
evidence_level: source
checks:
- id: intent1
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 325
  has: _verifySignature(_sigData, _feeParams.sig);
  says: the newIntent path with a bytes32 receiver checks the fee quote signature
  for:
  - what
- id: intent2
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 381
  has: _verifySignature(_sigData, _feeParams.sig);
  says: the newIntent paths with an address receiver (with or without Permit2) check the fee quote signature
  for:
  - what
- id: split
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 171
  has: _verifySignature(_sigData, _sig);
  says: newOrderSplitEvenly checks the fee quote signature
  for:
  - what
- id: order
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 252
  has: _verifySignature(_sigData, _sig);
  says: newOrder checks the fee quote signature
  for:
  - what
- id: recover
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  line: 432
  has: address _recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(_hash), _signature);
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 433
  - 435
  has: if (_recoveredSigner != feeSigner) {
  says: the recovered address must equal the stored feeSigner, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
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
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts on InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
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
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/contracts/intent/FeeAdapterV2.sol
  lines:
  - 411
  - 416
  has: feeSigner = _feeSigner;
  says: _updateFeeSigner writes the new key
  for:
  - action
  - justification
- id: onlyowner
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: ../../node_modules/@openzeppelin/contracts/access/Ownable.sol
  lines:
  - 63
  - 66
  has: if (owner() != _msgSender()) {
  says: onlyOwner admits only the owner
  for:
  - justification
- id: owner
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: pending
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: upd-safe
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  data: '0xb0834893000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  is: 0x
  says: updateFeeSigner sent by the owner Safe succeeds
  for:
  - action
  - evidence-3
  - justification
- id: upd-other
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  data: '0xb0834893000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: updateFeeSigner from another account reverts OwnableUnauthorizedAccount
  for:
  - justification
- id: safever
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - action
  - evidence-3
  - justification
- id: safethr
  call: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - justification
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
  - notes
- id: safecopy
  storage: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  slot: '0x0'
  is: '0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the owner runs the Safe 1.3.0 singleton
  for:
  - notes
- id: signer
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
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
  - justification
  - what
- id: signernonce
  nonce: '0xd148c7f37b346a4bd8e14f8c1f181f5f640481c8'
  is: 0
  says: the fee signer's account has sent no transaction
  for:
  - evidence-3
- id: spokeref
  call: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  fn: spoke()(address)
  is: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  says: the Everclear spoke this adapter creates intents on
  for:
  - what
- id: spokepaused
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: paused()(bool)
  is: false
  says: the spoke is not paused
  for:
  - notes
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
  says: the spoke's fee adapter at the block is this adapter
  for:
  - evidence-2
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
  - what
- id: spoke-ni1
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 136
  has: external whenNotPaused onlyFeeAdapter
  says: newIntent (bytes32 receiver) is onlyFeeAdapter
  for:
  - evidence-2
  - what
- id: spoke-ni2
  source: '0x1b97e14ac5cc126692dc6bce22f1c2e5fa6ccaae'
  file: src/contracts/intent/EverclearSpokeV6.sol
  line: 161
  has: external whenNotPaused onlyFeeAdapter
  says: newIntent (address receiver) is onlyFeeAdapter
  for:
  - evidence-2
  - what
- id: notauth-other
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
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x29d983fa'
  says: newIntent from another caller reverts EverclearSpoke_FeeAdapter_NotAuthorized
  for:
  - evidence-2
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
  - notes
- id: spoke-owner
  call: '0xa05a3380889115bf313f1db9d5f335157be4d816'
  fn: owner()(address)
  is: '0xa02a88f0bbd47045001bd460ad186c30f9a974d6'
  says: the spoke's owner is the same Safe that owns this adapter
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: 0
  says: the adapter holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: 11998
  says: the adapter holds 11,998 USDC base units
  for:
  - notes
- id: usdc-dec
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: USDC has 6 decimals, so 11,998 units are 0.011998 USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: 9998
  says: the adapter holds 9,998 USDT base units
  for:
  - notes
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint256)
  is: 6
  says: USDT has 6 decimals, so 9,998 units are 0.009998 USDT
  for:
  - notes
- id: gas
  bytecode: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL takes the remaining gas (GAS opcode), not a constant
  for:
  - notes
- id: team
  source: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  file: src/interfaces/common/IEverclearV2.sol
  line: 6
  has: Common interface for EverclearHub and EverclearSpoke
  says: the verified source names Everclear
  for:
  - project
  - what
- id: old-bytes
  code: '0x30ae75cecc2c06da9f881fbd105a3a5e7c11625c'
  is: contract
  bytes: 12764
  says: the older adapter runs other code (12,764 bytes)
  for:
  - notes
- id: this-bytes
  code: '0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e'
  is: contract
  bytes: 12779
  says: this adapter's runtime is 12,779 bytes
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
- who: r-d0185bfb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Everclear FeeAdapterV2 0xd0185bfb. All five intent entry points run _verifySignature: ECDSA.recover
    over a fee quote hashed with this adapter and the chain id must equal the stored feeSigner; OpenZeppelin ECDSA
    reverts on a zero recovery, so a feeSigner whose account takes real code stops every new intent. Live at block
    26,438,999: the spoke 0xa05a...d816 (EverclearSpokeV6, not paused) has feeAdapter set to this address, and newIntent
    is onlyFeeAdapter (a call from another address reverts NotAuthorized). The owner is a Safe 1.3.0 with 2 of 6
    signers (0xa02a...74d6) and no pending owner; in simulation its updateFeeSigner call succeeds. feeSigner 0xd148...81c8
    has no code and nonce 0. The recovery passes all remaining gas. The adapter holds no ETH, 0.009998 USDT and
    0.011998 USDC. Rated INFORMATIONAL, PQ-17, liveness; this sits beside the PQ-4 fee-signer card. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads confirm live intents require feeSigner ECDSA quotes and the owner Safe can rotate that key before migration."
  claims: "55400cc2d94afdb55d3cc7778cdbb66c1afe88a48198f038915a1bd2e670bfe5"
related: []
---

## What happens

Everclear's spoke takes new intents only from this fee adapter, which creates each one only with a fee quote that its stored feeSigner key signs with ECDSA. If that key's account takes real code, every new intent fails; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd0185bfb8107c5b2336bc73ce3fdd9bfb504540e#code) recovers each fee quote with ECDSA, reverts on a zero result and requires the stored feeSigner.
- The [spoke](https://etherscan.io/address/0xa05a3380889115bf313f1db9d5f335157be4d816) names this adapter as its fee adapter and rejects newIntent from any other caller.
- The [owner Safe](https://etherscan.io/address/0xa02a88f0bbd47045001bd460ad186c30f9a974d6) can replace the key with updateFeeSigner; the signer's account has no code and has sent no transaction.

## Reviewer notes

### Mechanism

The three newIntent overloads (through _newIntent, lines 325 and 381), newOrderSplitEvenly (line 171) and newOrder (line 252) call _verifySignature before spoke.newIntent. _verifySignature hashes the quote with this adapter and the chain id (line 427), marks the hash used (lines 429-430), then ECDSA.recover over the eth-signed hash (line 432) must equal the stored feeSigner (lines 433-435). OpenZeppelin's ECDSA reverts on a zero recovery, so under EIP-8151 a feeSigner with real code makes every quote fail. The owner-only updateFeeSigner (lines 77-81) writes a new key. State at block 26,438,999: the spoke 0xa05a...d816 (EverclearSpokeV6 behind a proxy, not paused) has feeAdapter set to this address, and its newIntent overloads are onlyFeeAdapter (a call from 0x...dead reverts EverclearSpoke_FeeAdapter_NotAuthorized). owner() is the Safe 0xa02a...74d6 (1.3.0, 2 of 6, no pending owner); an updateFeeSigner call from it succeeds in simulation and one from another account reverts. The same Safe owns the spoke and can point it at another adapter with updateFeeAdapter. feeSigner 0xd148...81c8 has no code and nonce 0. The adapter holds no ETH, 0.009998 USDT and 0.011998 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only calls ECDSA.recover (line 432).
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile passes all remaining gas (GAS then STATICCALL in the runtime code).
- Ruled out: a duplicate: this address's quantum-forgery card (fee-signer, PQ-4) covers a forged key; this notice covers the key's account taking real code. The older adapter 0x30ae...625c runs other code (12,764 bytes against 12,779 here) and has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
