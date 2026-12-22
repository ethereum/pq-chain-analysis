---
id: polkabridgelaunchpadv2-7df76a64-rotate-signer-before-migrating
format: 2
title: Dormant PolkaBridge launchpad owner must rotate key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant now; if the owner's account takes real code before it hands over ownership, staker-round
  purchases revert.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  name: PolkabridgeLaunchPadV2
  code: verified
  code_url: https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code
  copies: 2
  family: 841496445679a6044bcff51fb8743af6
  upgradeable: 'no'
  admin: '0x3a6ce939c766005908d4bf3f77cd07f35248fb5f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership with transferOwnership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: code
  code: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  is: contract
  bytes: 17966
  says: the address holds 17,966 bytes of contract code at the block
  for:
  - notes
- id: owner
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: owner()(address)
  is: '0x3a6ce939c766005908d4bf3f77cd07f35248fb5f'
  says: owner() returns 0x3a6ce939c766005908d4bf3f77cd07f35248fb5f at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x3a6ce939c766005908d4bf3f77cd07f35248fb5f'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x3a6ce939c766005908d4bf3f77cd07f35248fb5f'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - what
- id: sig
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 327
  - 334
  has: if (pools[poolIndex].Type == 2) { bytes32 _hash = keccak256(abi.encodePacked(msg.sender, stakeAmount)); bytes32
    messageHash = _hash.toEthSignedMessageHash(); require( owner() == ecrecover(messageHash, v, r, s), "owner should
    sign purchase info" );
  says: a type-2 purchase recovers the signer with ecrecover and requires it to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: time
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 337
  - 341
  has: block.timestamp <= pools[poolIndex].End
  says: purchaseIDO requires the call to fall inside the pool's sale window
  for:
  - evidence-3
  - justification
  - what
- id: add-pool
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 170
  - 180
  has: uint256 _type, IERC20 idoToken, uint256 maxPurchaseTier1, uint256 maxPurchaseTier2, uint256 maxPurchaseTier3,
    uint256 totalCap, uint256 totalToken, uint256 ratePerETH, uint256 minimumTokenSoldout, uint256 minimumStakeAmount
    ) public onlyOwner {
  says: addPool takes a pool type and sale window and only the owner can call it
  for:
  - evidence-3
  - what
- id: add-body
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 182
  - 187
  has: 'pools.push( IDOPool({ Id: id, Begin: begin, End: end, Type: _type,'
  says: addPool stores a new pool with the given begin, end and type
  for:
  - evidence-3
  - what
- id: update-pool
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 252
  - 266
  has: function updatePool( uint256 pid, uint256 begin, uint256 end, uint256 maxPurchaseTier1, uint256 maxPurchaseTier2,
    uint256 maxPurchaseTier3, uint256 totalCap, uint256 totalToken, uint256 ratePerETH, IERC20 idoToken, uint256
    minimumTokenSoldout, uint256 pooltype, uint256 minimumStakeAmount ) public onlyOwner {
  says: updatePool takes begin, end and type and only the owner can call it
  for:
  - evidence-3
  - what
- id: update-begin-end
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 268
  - 273
  has: if (begin > 0) { pools[poolIndex].Begin = begin; } if (end > 0) { pools[poolIndex].End = end; }
  says: updatePool writes a new begin and end when they are nonzero
  for:
  - evidence-3
  - what
- id: update-type
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: PolkabridgeLaunchPadV2.sol
  lines:
  - 301
  - 303
  has: if (pooltype > 0) { pools[poolIndex].Type = pooltype; }
  says: updatePool writes a new type when it is nonzero
  for:
  - evidence-3
  - what
- id: onlyowner
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: Ownable.sol
  lines:
  - 37
  - 47
  has: 'require(isOwner(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the current owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: Ownable.sol
  lines:
  - 65
  - 67
  has: function transferOwnership(address newOwner) public virtual onlyOwner { _transferOwnership(newOwner); }
  says: transferOwnership is called by the current owner to replace the owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-set
  source: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  file: Ownable.sol
  lines:
  - 72
  - 75
  has: _owner = newOwner;
  says: transferOwnership writes the new owner into storage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: clock
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block timestamp is 1794969479, after every pool's end time
  for:
  - evidence-3
  - justification
  - what
- id: pool-count
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 11
  reverts: true
  says: 'no eleventh pool exists: getPoolInfo(11) reverts'
  for:
  - evidence-3
  - justification
  - what
- id: pool-1
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 1
  is:
  - 1633960800
  - 1633964400
  - 2
  - 8750000000000000000000
  - 211268750000000000000000
  - '0x0fd67b4ceb9b607ef206904ec73459c4880132c9'
  says: pool 1 is a staker-round pool whose sale window ends at 1633964400
  for:
  - evidence-3
  - justification
  - what
- id: pool-2
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 2
  is:
  - 1633960800
  - 1633964400
  - 3
  - 8750000000000000000000
  - 36750000000000000000000
  - '0x0fd67b4ceb9b607ef206904ec73459c4880132c9'
  says: pool 2 is a type-3 pool whose sale window ends at 1633964400
  for:
  - evidence-3
  - justification
  - what
- id: pool-3
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 3
  is:
  - 1634554800
  - 1634558400
  - 2
  - 16818100000000000000000
  - 227093774293875609418688
  - '0x31903e333809897ee57af57567f4377a1a78756c'
  says: pool 3 is a staker-round pool whose sale window ends at 1634558400
  for:
  - evidence-3
  - justification
  - what
- id: pool-4
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 4
  is:
  - 1634554800
  - 1634558400
  - 3
  - 16818100000000000000000
  - 45408870000000000000000
  - '0x31903e333809897ee57af57567f4377a1a78756c'
  says: pool 4 is a type-3 pool whose sale window ends at 1634558400
  for:
  - evidence-3
  - justification
  - what
- id: pool-5
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 5
  is:
  - 1634904000
  - 1634907600
  - 2
  - 133333330000000000000000
  - 797999980050000000000000
  - '0xa4cb0dce4849bdcad2d553e9e68644cf40e26cce'
  says: pool 5 is a staker-round pool whose sale window ends at 1634907600
  for:
  - evidence-3
  - justification
  - what
- id: pool-6
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 6
  is:
  - 1635248060
  - 1735248060
  - 3
  - 133333330000000000000000
  - 265999993350000000000000
  - '0xa4cb0dce4849bdcad2d553e9e68644cf40e26cce'
  says: pool 6 is a type-3 pool whose sale window ends at 1735248060
  for:
  - evidence-3
  - justification
  - what
- id: pool-7
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 7
  is:
  - 1635861600
  - 1635865200
  - 2
  - 280000000000000000000000
  - 2666160000000000000000000
  - '0x65e6b60ea01668634d68d0513fe814679f925bad'
  says: pool 7 is a staker-round pool whose sale window ends at 1635865200
  for:
  - evidence-3
  - justification
  - what
- id: pool-8
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 8
  is:
  - 1635861600
  - 1635865200
  - 3
  - 280000000000000000000000
  - 666400000000000000000000
  - '0x65e6b60ea01668634d68d0513fe814679f925bad'
  says: pool 8 is a type-3 pool whose sale window ends at 1635865200
  for:
  - evidence-3
  - justification
  - what
- id: pool-9
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 9
  is:
  - 1636379970
  - 1636383600
  - 2
  - 65714280000000000000000
  - 570531236719999999982442
  - '0xdefac16715671b7b6aeefe012125f1e19ee4b7d7'
  says: pool 9 is a staker-round pool whose sale window ends at 1636383600
  for:
  - evidence-3
  - justification
  - what
- id: pool-10
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: getPoolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 10
  is:
  - 1636379970
  - 1636383600
  - 3
  - 65714280000000000000000
  - 141942844800000000000000
  - '0xdefac16715671b7b6aeefe012125f1e19ee4b7d7'
  says: pool 10 is a type-3 pool whose sale window ends at 1636383600
  for:
  - evidence-3
  - justification
  - what
- id: empty-sig
  call: '0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350'
  fn: purchaseIDO(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 1500000000000000000000
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: owner should sign purchase info
  says: a purchase with an empty signature reverts on the owner-signature check
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns the recovered address only for empty code or an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7df76a64, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: PolkabridgeLaunchpadV2 0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350''s purchaseIDO
    for type-2 pools requires ecrecover == owner() (lines 327-334); transferOwnership is onlyOwner and the owner
    0x3a6c...fb5f (no code, nonce 88) can rotate first. The signed path is dormant at the block because all ten
    pools'' sale windows have ended; the owner can reopen one with addPool/updatePool. An empty signature reverts
    ''owner should sign purchase info''. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseIDO requires owner()==ecrecover for type-2 pools (lines 327-334); owner is a code-less live key, every pool window has ended, and addPool/updatePool/transferOwnership can reopen or rotate."
  claims: "d25b9c70de9618332f1f22aa9cce106acbf4bba83a5f6fee00e7d2cf15b50819"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseIDO requires owner()==ecrecover for type-2 pools (lines 327-334); owner is a code-less live key, every pool window has ended, and addPool/updatePool/transferOwnership can reopen or rotate."
  claims: "d25b9c70de9618332f1f22aa9cce106acbf4bba83a5f6fee00e7d2cf15b50819"
related: []
---

## What happens

Staker-round purchases need the owner's signature. Sale windows have ended, so the path is not active at the block; the owner can reopen one with addPool or updatePool. If the owner's account takes real code before transferring ownership, purchases revert; an EIP-7702 delegation still works.

## Evidence

- [The verified source](https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code) requires type-2 purchases to recover the signer and match owner().
- [The owner](https://etherscan.io/address/0x3a6ce939c766005908d4bf3f77cd07f35248fb5f) can replace its key with transferOwnership, which writes the new owner.
- [Every pool](https://etherscan.io/address/0x7df76a64ae3dc2f818f969fe081ea52ab8cbc350#code) has passed its sale window at the block; the owner can reopen one with addPool or updatePool.

## Reviewer notes

### Mechanism

purchaseIDO (PolkabridgeLaunchPadV2.sol lines 318-341): for a pool whose Type is 2 it hashes keccak256(abi.encodePacked(msg.sender, stakeAmount)), applies toEthSignedMessageHash and requires owner() == ecrecover(messageHash, v, r, s) (raw ecrecover; the ECDSA library is used only for the hash prefix). It then requires block.timestamp within the pool's Begin..End. At block 26,438,999 owner() is 0x3a6ce939c766005908d4bf3f77cd07f35248fb5f (no code, nonce 88). getPoolInfo(1..10) returns ten pools; type-2 pools are 1, 3, 5, 7, 9, ending in 2021 (1633964400, 1634558400, 1634907600, 1635865200, 1636383600); the latest end, 1735248060, belongs to type-3 pool 6; getPoolInfo(11) reverts; the block timestamp is 1794969479. addPool (onlyOwner, lines 167-200) pushes a new pool with Type _type, Begin and End; updatePool (onlyOwner, lines 252-305) writes Begin, End and Type of an existing pool. transferOwnership (Ownable.sol lines 65-67 and 72-75, onlyOwner) sets _owner = newOwner. EIP-8151 makes ecrecover return empty output when the recovered account has raw code that is not an EIP-7702 delegation indicator, so owner() == ecrecover(...) fails once the owner's account has real code; transferring ownership to a new key first avoids it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: none; purchaseIDO compares the raw ecrecover output directly with owner() (lines 327-334).
- Ruled out: a forged or empty signature passing today: purchaseIDO on pool 1 with v=r=s=0 reverts 'owner should sign purchase info'; the recovered address is not the owner (owner() is 0x3a6ce939c766005908d4bf3f77cd07f35248fb5f).
- Ruled out: a proxy or implementation not used on its own: not a proxy (no delegatecall, no upgrade selector); the code runs at this address with its own state, ten pools and their sale records, and an owner that has sent transactions (nonce 88).
- Ruled out: closed for good: no; the owner can call addPool or updatePool to open a new type-2 window, and transferOwnership to replace the key.
- Ruled out: the key already a contract: the owner account holds no code at the block and has sent transactions (nonce 88), so it signs with its own key today.
- Ruled out: a direct path without the signature for type-2 purchases: no; Type == 2 requires the recovered owner (lines 327-334). Type 1 and type 3 pools do not check a signature, but they are other pools.
- Ruled out: another copy of the code: the row's family counts two addresses; this card's checks read only this address's own state, which is in use.
- Ruled out: a second signature check elsewhere in the code: the ECDSA library's recover is defined but unused; the only ecrecover call on a signed path is in purchaseIDO (line 332).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
