---
id: contract-2f0f844c-operator-signature
format: 2
title: USDC payout pool authorises payouts and fees with two forgeable ECDSA signatures
status: candidate
severity:
justification: Two ECDSA signatures from a rotating-key contract authorise USDC payouts and fees; a CRQC holder could forge them.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xc883e93ee9a8e0acafb611b52e2c6a999c3439efbee6eba01bd1df310f9d847a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: trace
checks:
- id: module
  bytecode: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  has: 7f000000000000000000000000b4ea1188df710cbcc3a6ced49c674345fb0d21f4
  says: unknown calls are forwarded to module 0xb4ea1188, a constant
  for:
  - what
  - evidence-1
- id: not-local
  bytecode: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  has: 63d7b6e8b2
  absent: true
  says: the signed function is not in the contract's own dispatcher
  for:
  - what
- id: module-no-1271
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 1626ba7e
  absent: true
  says: the module that recovers the signers holds no ERC-1271 selector
  for: [notes]
- id: module-no-1271-shift
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for: [notes]
- id: signed-1
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 63d7b6e8b2
  says: the module dispatches 0xd7b6e8b2
  for:
  - what
- id: signed-2
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 638334986a
  says: the module dispatches 0x8334986a
  for:
  - what
- id: recover
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the module recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: pays-usdc
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: the module pays in USDC, whose address it carries as a constant
  for:
  - what
  - evidence-2
- id: transfer-selector
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 63a9059cbb
  says: and builds an ERC-20 transfer call
  for:
  - evidence-2
  - notes
- id: roles
  logs: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26515134
  to: 26515169
  min: 9
  says: roles were granted at setup
  for:
  - notes
- id: role-1
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaef88082b8671e875d97d0d6c81d06fb9e76f97b3ad7523a55a378e5298aeeee'
  - '0x5a7d86d22c4d96290afc3102339ca3edbd78d27d'
  is: 'true'
  says: one role holder is flagged for this contract
  for:
  - notes
- id: role-2
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x79cb940594c3540c6481e967e070f06daf68bf3b58a3f17cf59904ddf1ee0772'
  - '0x8fd93633233b7d1a7ee95b1db931960779337054'
  is: 'true'
  says: a second role holder is flagged
  for:
  - notes
- id: role-3
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd004cbca5091676c31a31c4d3c49a3cdf52626ededd2158ee61cc5a8cdca659f'
  - '0xb7da015381ada8040d7a44b973580e38fe3dac01'
  is: 'true'
  says: a third role holder is flagged
  for:
  - notes
- id: admin-role
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf7a915b700114a36b4260ff5395db09d30b8b70b'
  is: 'true'
  says: one account holds the admin role over the flags
  for:
  - notes
- id: door-is-contract
  code: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  is: contract
  says: the DOOR role holder is a contract, not a key
  for: [notes]
- id: door-keys
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0x46f0975a'
  is: '0x000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c0000000000000000000000000000000000000000000000000000000000000047000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c000000000000000000000000000000000000000000000000000000006b10fbf3000000000000000000000000aec25aa2fc1159317ea7a75f28a731823e3a64fc'
  says: the DOOR contract returns its current and previous key (both 0x108070a4), a rotation time and a third address
  for: [notes]
- id: request-needs-account
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  data: '0x8334986a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18d32000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xf3821b68000000000000000000000000000000000000000000000000000000000000beef'
  says: a request for an account the pool does not know fails before any signature is read
  for: [notes]
- id: payout-empty-claims
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  data: '0xd7b6e8b20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047000000000000000000000000000000000000000000000000000000006b18d320000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000032'
  says: a payout for claim id 0 reverts out of bounds because the claims array at slot 0x2a is empty
  for: [notes]
- id: door-entry-zero
  call: '0x8fd93633233b7d1a7ee95b1db931960779337054'
  data: '0xad5bdfdb000000000000000000000000108070a4c32ac94f31205b23bc5c70239782461c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the DOOR per-account entry the payout reads is two zero words for the current key at the block
  for: [notes]
- id: pool-money
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: totalMoney()(uint256)
  is: 0
  says: the pool's money total is zero at the block
  for: [notes]
- id: pool-insurance
  call: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  fn: totalInsurance()(uint256)
  is: 0
  says: and so is its insurance total
  for: [notes]
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  is: 0
  says: The pool holds 0 USDC at the block
  for:
  - what
  - evidence-3
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  is: 0
  says: The pool holds no USDT at the block
  for:
  - what
  - notes
- id: held-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  is: 0
  says: The pool holds no DAI at the block
  for:
  - what
  - notes
- id: held-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  is: 0
  says: The pool holds no WETH at the block
  for:
  - what
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the decompiled module recovers two signers with ECDSA and pays USDC from the pool, the node re-ran the door and pool reads, and the module holds no ERC-1271 selector literal or shifted"
  claims: "dfed6361211975df1cfa07cd8f3ed2812f4e64046b55fc20c2bacabb14f6f9a5"
related: []
---

## What happens

This USDC pool pays a claim out of its own balance once two ECDSA signatures match keys a separate rotating-key contract holds; a second signed call sets an account's fee. Forged keys would drive both. It holds no USDC, USDT, DAI or WETH at this block, so it is dormant.

## Evidence

- The [decompiled module](code/0xc883e93ee9a8e0acafb611b52e2c6a999c3439efbee6eba01bd1df310f9d847a.sol) recovers two ECDSA signers per signed call and checks them against the keys the DOOR contract 0x8fd9…7054 returns from 0x46f0975a; a mismatch reverts 0xc109e3cd.
- The payout 0xd7b6e8b2 pays in USDC (0xa0b8…eb48, carried as a constant) with an ERC-20 transfer from the pool's balance; the [contract](https://etherscan.io/address/0x2f0f844c566df08b3042ba99e8b69449b11d2cbe#code) delegatecalls the module.
- At block 26,590,000 [the pool](https://etherscan.io/address/0x2f0f844c566df08b3042ba99e8b69449b11d2cbe) returns 0 from totalMoney() and totalInsurance(), a payout for claim id 0 reverts Panic 0x32 (empty claims array), and the pool holds no USDC.

## Reviewer notes

### Mechanism

Main 0x2f0f844c delegatecalls a hardcoded immutable module 0xb4ea1188. Payout 0xd7b6e8b2 and request 0x8334986a each recover two signers (tryRecover) and check them against keys the DOOR contract 0x8fd93633 returns from 0x46f0975a: signature 1 the epoch's current or previous key (previous until the rotation time), signature 2 the door's third key; a mismatch reverts 0xc109e3cd. The EIP-712 digest is written to the mapping at slot 0x29 and a reused digest reverts, so slot 0x29 is a used-digest set, not a role table; the AccessControl roles hasRole reads (DOOR, REFEREE, PAUSER) live in a separate _roles mapping. Payout: loads claims[claimId] (array slot 0x2a), requires the status byte 1 and a known account, runs ordering checks on the signed amounts (revert 0x2989c191), calls the door again (0xad5bdfdb; revert 0xf923b745 on a zero entry), subtracts the amount from a 64-bit total packed in slot 0x0e, then transfers USDC from balanceOf(this) to an address loaded from the claim record (0x1687), not from the signed payload. Claims are written by 0xda1abfa9 and 0x0fe0f70a, which take no signature and use the caller. Request sets a fee rate and a high-water amount (slot 0x28); no token moves.

### Checks

- exits: no verified source; admin withdrawals not read.
- not a proxy (a DELEGATECALL or upgrade selector is present);  proxy slots empty; not a clone; value at the block $0; no isValidSignature selector in the recovering module, literal or built by a shift.
- slot 0x29 at 0x4e0d-0x4e3c: keccak(key . 0x29) is read, then set to 1 if clear — a used-digest set, not a role grant.

### History

- 2026-12-10: traced for #1122 by skylenet. Payout 0xd7b6e8b2 pays USDC from the pool's balance to an address read from the claim record, not the signed payload; claims are opened by the caller without a signature. Corrected: slot 0x29 is the used-digest set, not the role table. Both signatures passed on a fork with test keys; the call stopped at the door's per-account gate, so no transfer ran.
- 2026-12-10: narrowed for #1122: request 0x8334986a needs an account the pool knows (none at the block) and checks both signatures against the DOOR's keys.
- 2026-12-10: read for #1040 by skylenet: only deployer setup so far; no token moved.
- 2026-12-11: `absent` made boolean; module no-1271 checks added; clean at the block (task #1649).
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-12: #2128: pool holds no USDT, DAI or WETH either; dormant. The payout stops before the amount/cap logic, so the cap stays unread.

### Questions

- Dormant at the block. Still open: the payout 0xd7b6e8b2 ends before any amount or cap logic, so no check can say whether forged DOOR signatures release more than a claim's cap or only what it records, nor whose money. Blocked on verified source or the team; severity, impact, action stay empty.
