---
id: worldsescrow-2f53e033-rotate-signer-before-migrating
format: 2
title: Worlds escrow signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: First stakes need the stored signer's signature unless the owner writes the world's weight; the key
  is replaceable.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  name: WorldsEscrow
  code: verified
  code_url: https://etherscan.io/address/0x2f53e033c55eb6c87cea259123c0a68ca3578426#code
  copies: 1
  admin: '0xf199e42d09933602dcb7f0d76c678fa995f5f3b6'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Set a replacement signer with setSigner before the signer key's account takes real code.
evidence_level: source
checks:
- id: initial
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 106
  - 107
  has: abi.encode(_tokenIds, _weights, _msgSender(), _maxTimestamp, address(this))), _signature), "E7"
  says: a first stake requires a signature over the worlds, weights, caller and expiry
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 292
  - 294
  has: recover(_signature) == WorldsEscrowStorage.layout().signer
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 61
  - 63
  has: function setSigner(address _signer) external onlyOwner checkForUpgrade
  says: setSigner replaces the stored signer, and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: owner()(address)
  is: '0xf199e42d09933602dcb7f0d76c678fa995f5f3b6'
  says: the owner that can call setSigner is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf199e42d09933602dcb7f0d76c678fa995f5f3b6'
  is: empty
  says: the owner is an account with no code, so it can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xf199e42d09933602dcb7f0d76c678fa995f5f3b6'
  is: 100
  says: the owner account has sent 100 transactions, so it is live
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  slot: '0x182f2d10717f147cdc0726110024d37e6af37e0338e42487d6950f1c5e2e64a6'
  is: '0x0000000000000000000000001ec833adde9e39cd6778c5244a1f7bfcebbf38bd'
  says: the stored signer (slot keccak256('slot.worlds.escrow')+10008) is 0x1ec8...38bd
  for:
  - evidence-3
- id: signer-code
  code: '0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd'
  is: empty
  says: the stored signer is an account with no code at the block
  for:
  - evidence-3
- id: other-key
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: initialStake(uint256[],uint256[],address,uint16,uint16,uint16,uint32,uint32,bytes)()
  args:
  - - 1
  - - 27539
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 0
  - 0
  - 0
  - 0
  - 4294967295
  - '0x1b145fe163ac076f4df62c764527373aa2449487f31c611f9d2097ca858c3af3312f7b5efccabccda6aedbd38cd20553119eefacb05c63e3ca551a2f74f095d81b'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024537'
  says: a valid signature from another key is refused with the contract's own invalid-signature error
  for:
  - evidence-1
- id: no-recovery
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: initialStake(uint256[],uint256[],address,uint16,uint16,uint16,uint32,uint32,bytes)()
  args:
  - - 1
  - - 27539
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - 0
  - 0
  - 0
  - 0
  - 4294967295
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing reverts the first stake, as a signer with real code would
  for:
  - what
- id: initial-entry
  selector: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: initialStake(uint256[],uint256[],address,uint16,uint16,uint16,uint32,uint32,bytes)
  says: the code that runs has the first-stake entry
  for:
  - what
- id: setweight
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 52
  - 59
  has: function setWeight(uint[] calldata _tokenIds, uint[] calldata _weights) external onlyOwner checkForUpgrade
  says: the owner can write a world's weight itself, without a signature
  for:
  - justification
- id: stake-sel
  selector: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: stake(uint256[],address,uint16,uint16,uint16,uint32)
  says: the later-stake entry takes no signature argument
  for:
  - notes
- id: weight-gate
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  line: 150
  has: require(_weight != 0, "EA");
  says: stake needs the world's weight already set
  for:
  - notes
- id: worldinfo
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: getWorldInfo(uint256)((uint16,address,uint16,uint16,uint16,uint32))
  args:
  - 1
  is:
  - 27539
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - 0
  says: world 1 keeps its weight after unstaking, with no staker
  for:
  - notes
- id: unstake
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 194
  - 215
  has: require(WorldsEscrowStorage.layout().worldInfo[tokenId].owner == _msgSender(), "E9");
  says: unstaking is gated by the caller owning the world, not by a signature
  for:
  - what
- id: claim
  source: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  file: contracts/WorldsEscrow.sol
  lines:
  - 230
  - 236
  has: uint rewardAmount = _updateUserRewards(_msgSender(), 0, false);
  says: claim pays the caller's accrued rewards and takes no signature
  for:
  - what
- id: worlds-held
  call: '0x8d9710f0e193d3f95c0723eaaf1a81030dc9116d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  is: 5247
  says: the escrow holds 5,247 Worlds NFTs for their stakers
  for:
  - what
  - whose
- id: topia-held
  call: '0xccccb68e1a848cbdb5b60a974e07aae143ed40c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  is: 768273094644751669666737687
  says: the escrow holds the TOPIA reward pool
  for:
  - whose
- id: route-initial
  storage: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  slot: '0x617b1439b385059bbb5c7c6e628588a5aa6cbe247f2a907e9320feed3f49823d'
  is: 0
  says: no upgrade route is set for initialStake at the block
  for:
  - notes
- id: route-setsigner
  storage: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  slot: '0x1eb8ead0560237a8818416af08012e9888eb4946374cb9239ba449149d3c52fe'
  is: 0
  says: no upgrade route is set for setSigner at the block
  for:
  - notes
- id: gas
  bytecode: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  has: 6020604051602081039080840390855afa
  says: the recovery call forwards all remaining gas, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature entry
  for:
  - notes
- id: world7
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: getWorldInfo(uint256)((uint16,address,uint16,uint16,uint16,uint32))
  args:
  - 7
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - 0
  says: world 7 has no weight and no staker at the block, so its first stake needs the signer's signature
  for:
  - what
- id: world17
  call: '0x2f53e033c55eb6c87cea259123c0a68ca3578426'
  fn: getWorldInfo(uint256)((uint16,address,uint16,uint16,uint16,uint32))
  args:
  - 17
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - 0
  says: world 17 also has no weight and no staker at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-2f53e033, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WorldsEscrow (verified, 24,274 bytes): initialStake needs a signature that recovers to the stored
    signer (slot keccak("slot.worlds.escrow")+10008, currently 0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd, an account
    with no code); setSigner is onlyOwner and the owner 0xf199e42d... is a live EOA, so the holder rotates the key
    before migrating. Kept PQ-17, INFORMATIONAL: the escrow holds 5,247 Worlds NFTs and 768,273,094 TOPIA, unstake
    and claim need no signature, and worlds 7 and 17 still have weight zero so a first stake there needs the signature
    today. Fix: setSigner before the signer''s account takes real code. Corrections from the first refuter: the
    justification now says the signature is needed unless the owner writes the world''s weight with setWeight (an
    owner act, not a path around the notice), and the open question was replaced by two getWorldInfo checks that
    answer it. The second refuter agreed on the corrected text.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-runs: the verified source lines for initialStake, _verifySignerSignature, setSigner and setWeight, the stored signer and its empty code, the live owner and its nonce, a refused signature from another key, a zero-recovery revert, worlds 7 and 17 with weight zero, the worlds and TOPIA balances, the unset upgrade routes, all-gas ecrecover and both ERC-1271 selectors absent. PQ-17 INFORMATIONAL follows: a stored key with an owner-only setter, whose migration stops first stakes."
  claims: "dc803595b7b03f78d07ceceb1d22901d0b755d42facb09187e264644b50788b4"
related: []
---

## What happens

The escrow holds staked TOPIA Worlds NFTs; a first stake through initialStake needs the stored signer's signature. If that key's account takes real code, initialStake reverts until the owner replaces the key; an EIP-7702 delegation keeps working. Unstaking and claiming need no signature.

## Evidence

- [initialStake](https://etherscan.io/address/0x2f53e033c55eb6c87cea259123c0a68ca3578426#code) requires the signature to recover to the stored signer; a valid signature from another key is refused.
- [setSigner](https://etherscan.io/address/0x2f53e033c55eb6c87cea259123c0a68ca3578426#code) replaces that key and only the owner can call it; the owner is a live account with no code.
- The stored signer is [0x1ec8…38bd](https://etherscan.io/address/0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd), an account with no code at the block.

## Reviewer notes

### Mechanism

initialStake (WorldsEscrow.sol, lines 90-130) requires _verifySignerSignature over keccak256(abi.encode(token ids, weights, msg.sender, max timestamp, this address)) at lines 106-107. That helper (lines 292-294) recovers the eth-signed hash with OpenZeppelin's ECDSA and compares it with the signer held in WorldsEscrowStorage at slot keccak256('slot.worlds.escrow')+10008, which holds 0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd at the block, an account with no code. OpenZeppelin's recover reverts with 'ECDSA: invalid signature' when ecrecover returns nothing, which is what EIP-8151 makes it do for a signer whose account has real code. setSigner (lines 61-63) replaces the key and is onlyOwner; the owner 0xf199e42d... is an account with no code that has sent 100 transactions. A world keeps its weight after unstaking, so a later stake (lines 133-161) needs no signature, and the owner can write a weight itself with setWeight (lines 52-59) to let a first stake happen without the signer. unstake (lines 194-215) and claim (lines 230-236) check no signature. The escrow holds 5,247 Worlds NFTs and the TOPIA reward pool at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignerSignature compares only the ECDSA recovery (lines 292-294), and neither isValidSignature selector is in the runtime code.
- Ruled out: the key unset or held by an account with code: the stored signer at the block is 0x1ec833adde9e39cd6778c5244a1f7bfcebbf38bd, an account with no code.
- Ruled out: the path closed for good: the owner is a live account with no code that can call setSigner.
- Ruled out: a first stake with no signature at all: stake needs the world's weight already set (line 150), which initialStake or the owner's setWeight provides.
- Ruled out: funds locked by the signer's migration: unstaking and claiming check no signature, and a weighted world can be staked again without one.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all remaining gas, so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: another party's signature re-checked later: the signature is checked in the same call that stakes, so nothing another party relied on is re-checked.
- Ruled out: an upgrade route already replacing initialStake or setSigner: the per-selector upgrade mapping is empty for both at the block.
- Ruled out: a sender's gas limit: the study's record holds no replay of a transaction of this code.
- Ruled out: the signature no longer needed anywhere: worlds 7 and 17 have no weight and no staker at the block, so a first stake there still needs it; the owner could write a weight with setWeight, which is the owner's own act and not a path around the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
