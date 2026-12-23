---
id: contract-c095a0ca-rotate-signer-before-migrating
format: 2
title: Signed runs stop if this contract's owner account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves to real code, and the owner can hand over ownership by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  code: bytecode
  code_url: https://etherscan.io/address/0xc095a0ca737daf76679a3b372e82e25b6587f608#code
  proxy_of: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key that will keep signing, or upgrade, when the owner's account moves to real code.
evidence_level: bytecode
checks:
- id: sigsel
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 63e482301e
  says: the code dispatches selector 0xe482301e, its signed entry
  for:
  - what
- id: len65
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 5b916041036114ab57
  says: a signature whose length is not 65 bytes jumps to the InvalidSignature revert
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 60015afa
  says: the code calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: ownercmp
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 7f4a9d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e9005473ffffffffffffffffffffffffffffffffffffffff1690565b73ffffffffffffffffffffffffffffffffffffffff1690565b9116036114ab57
  says: the recovered address is compared with the stored owner; a mismatch jumps to the InvalidSignature revert
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 5b60046040517f8baa579f000000000000000000000000000000000000000000000000000000008152fd
  says: that jump target reverts with InvalidSignature(), selector 0x8baa579f
  for:
  - evidence-1
  - what
- id: commitread
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 6111c4835f527f4a9d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e90460205260405f2090565b54801561163057
  says: the signed entry reads the commitment map and reverts when the hash has no entry
  for:
  - what
- id: commitwrite
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 43611a75825f527f4a9d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e90460205260405f2090565b55
  says: commit stores the current block number in the same commitment map
  for:
  - what
- id: window
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 5b600181106115f1576101001061152257
  says: a commitment younger than 1 block or older than 256 blocks makes the signed entry revert
  for:
  - what
- id: mindelay
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: MIN_REVEAL_DELAY()(uint256)
  is: 1
  says: the minimum commitment age is 1 block
  for:
  - what
- id: expiry
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: COMMIT_EXPIRY()(uint256)
  is: 256
  says: a commitment expires after 256 blocks
  for:
  - what
- id: commitown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: commit(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can post a commitment at the block
  for:
  - what
- id: commitx
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: commit(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: another caller posting a commitment gets Unauthorized
  for:
  - what
- id: owner
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: owner()(address)
  is: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  says: the owner whose signature the entry checks
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: paused
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: pausegate
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 60ff7f4a9d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e99d6e9015460a01c166116c757
  says: the signed entry reverts when the paused flag is set
  for:
  - what
- id: pauseown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: emergencyPause()()
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can pause the contract
  for:
  - what
- id: unpauseown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: unpause()()
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can unpause the contract
  for:
  - what
- id: xferown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can hand ownership to another address by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xferx
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: another caller transferring ownership gets Unauthorized
  for:
  - evidence-2
  - justification
- id: upown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  - 0x
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can upgrade the proxy by a direct call
  for:
  - action
  - evidence-2
  - what
- id: upx
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x82b42900'
  says: another caller upgrading gets Unauthorized
  for:
  - evidence-2
- id: nosig1271
  selector: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: rescue
  bytecode: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  has: 47806104b457005b5f80808084865af1
  says: rescueETH sends the whole balance with all remaining gas, not 2,300
  for:
  - notes
- id: rescueown
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: rescueETH()()
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  is: []
  says: the owner can call rescueETH at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  is: 0
  says: the address holds 0 ETH at the block
  for:
  - notes
- id: implowner
  call: '0x90b88ac26e3da160ebca34764e48ca8c759143e1'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own owner is the zero address
  for:
  - notes
- id: r-flash
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: receiveFlashLoan(address[],uint256[],uint256[],bytes)()
  args:
  - []
  - []
  - []
  - 0x
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  reverts_with: '0xf7a632f5'
  says: 'the owner cannot run the flash-loan leg directly: only the vault may call it'
  for:
  - notes
- id: r-swapcb
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: uniswapV3SwapCallback(int256,int256,bytes)()
  args:
  - 1
  - 0
  - '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000001f4'
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  reverts_with: '0x8568debf'
  says: the owner cannot run the swap callback directly
  for:
  - notes
- id: r-init
  call: '0xc095a0ca737daf76679a3b372e82e25b6587f608'
  fn: initialize(address,address)()
  args:
  - '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  - '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  from: '0xb353391a29e62f5bf146a99b3ad329b7193ba361'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot be called again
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
- who: r-c095a0ca, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: live ECDSA-only signed entry checked against the owner, who keeps transferOwnership
    and upgradeToAndCall; its attempts on the other entry points (now checks) show no direct path for the same act,
    so not PQ-19. Bytecode candidate, PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only ECDSA check (len65, recover, ownercmp, invsig) and the live path (paused false, owner commit ok) hold on the node; owner's direct transferOwnership and upgradeToAndCall succeed"
  claims: "2f6edf0fdd91436254877c195dfa7a24dac758a1faa806f19adb9c3ac4db65f8"
related: []
---

## What happens

Its signed entry needs the owner's 65-byte ECDSA signature and a commitment the owner posted 1 to 256 blocks before. It is live: not paused; the owner, an account without code, can pause or unpause it. If the owner's account takes real code, signed runs fail until it transfers ownership or upgrades.

## Evidence

- The [bytecode](https://etherscan.io/address/0x90b88ac26e3da160ebca34764e48ca8c759143e1#code) it runs recovers a 65-byte signature with ecrecover and reverts InvalidSignature unless it equals the owner.
- The [owner](https://etherscan.io/address/0xb353391a29e62f5bf146a99b3ad329b7193ba361) can call transferOwnership and upgradeToAndCall directly; another caller gets Unauthorized.

## Reviewer notes

### Mechanism

The proxy delegates to 0x90b88ac2. Selector 0xe482301e reverts when the paused flag (packed in the second storage slot of its namespace) is set, takes a transient lock and checks a deadline in the call data. It hashes the call with the caller's nonce, requires that commitment hash to hold a block number between 1 and 256 blocks old, builds an EIP-712 digest, and requires a signature of exactly 65 bytes, a low s and v 27 or 28. It calls the ecrecover precompile with all gas and reverts InvalidSignature (0x8baa579f) unless the result equals the stored owner. commit (owner only, not paused) stores the block number for a hash. transferOwnership, upgradeToAndCall, emergencyPause, unpause and rescueETH are owner only, by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: the code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a lost shortcut beside a direct call: the other entry points (the flash-loan and swap callbacks, initialize) revert when the owner calls them, so none runs the same act without the signature; the owner keeps transferOwnership and upgradeToAndCall.
- Ruled out: an ETH exit locked behind a 2,300-gas transfer: rescueETH sends the balance to the owner with all gas, and the address held 0 ETH at the block.
- Ruled out: the implementation used alone: its owner() reads the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
