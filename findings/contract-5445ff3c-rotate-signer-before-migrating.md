---
id: contract-5445ff3c-rotate-signer-before-migrating
format: 2
title: Account wallets bound to this payments hub must rotate before migrating
status: confirmed
severity: INFORMATIONAL
justification: Only a bound wallet that moves its account to code stops its refunds and wallet changes; it can rotate first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5445ff3cfff7e794ddec5069422b71429c72c8a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Ask each account to rotate its bound wallet with the wallet-change call before that wallet's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 60015afa
  says: the code calls the ecrecover precompile, and the recovered value is masked and compared with an expected value
  for: [what, evidence-1]
- id: personal-sign
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed flow hashes over the personal-sign prefix of a 32-byte digest
  for: [what, evidence-1]
- id: compare
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 6000516001600160a01b0391821691160361310457
  says: the recover routine masks the recovered address and reverts 0xf42e6ed0 unless it equals the value its caller passes
  for: [what, notes]
- id: callers
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 6103b46106f594600297898d8d6126c956
  says: the refund call 0xd2ef2447 (pc 0x06e4) builds its digest and returns into pc 0x03b4, which jumps to the recover routine at 0x3028
  for: [notes]
- id: refund-wallet
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 84600052600560205260406000206001810154946126eb86612a5556
  says: the refund digest reads field 1 (the account) of the payment in mapping slot 5 and looks up that account's wallet
  for: [notes]
- id: wallet-read
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 5b806000526009602052604060002054
  says: the wallet lookup (pc 0x2a55) reads the account's bound wallet from mapping slot 9
  for: [notes]
- id: wallet-write
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 60008781526009865260409020
  says: the bind and wallet-change tail (pc 0x2f98) writes the new wallet into mapping slot 9
  for: [notes]
- id: refund-record
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 60008c8152600c9093529290912092518355
  says: after the signature the refund call writes a record into mapping slot 12
  for: [what, notes]
- id: refunds-getter
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: 5b3461020b57602036600319011261020b57600435600052600c60205260a060406000
  says: the getter reached by refunds(bytes32), selector 0x8a172753, reads mapping slot 12
  for: [what, notes]
- id: refunds-selector
  selector: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: refunds(bytes32)
  says: the dispatcher has refunds(bytes32)
  for: [notes]
- id: bind-ok
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xa2ed966d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004105b233b650b4c563bac53033fdd1e2d18c644832bf8ca05d866a3fd18250bd8b41480ecc6ff4b8c1576072ee042fac179c9f306e429fc498417e2ed6e2880cd81c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: while paused, the controller binds a wallet to a new account (0xa2ed966d) with that wallet's signature
  for: [evidence-2, notes]
- id: bind-other-key
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xa2ed966d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ee8a67f4b6ed888f954662cd9023ae484d10abb6ad55e506f5742b6f2ada7d924d0fac6ff6c894f6e62ef6b71f7c6ab9b2f74612bd94bd9ba36c4c94c220ea0b1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf42e6ed0"
  says: the same bind signed by another key reverts 0xf42e6ed0, so it compares with the wallet named in the call
  for: [notes]
- id: bind-when-bound
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xa2ed966d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004105b233b650b4c563bac53033fdd1e2d18c644832bf8ca05d866a3fd18250bd8b41480ecc6ff4b8c1576072ee042fac179c9f306e429fc498417e2ed6e2880cd81c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x5445ff3cfff7e794ddec5069422b71429c72c8a7":
      stateDiff:
        "0xef7cb22f2dfd7733a3f2a30d2a5c86511f1dd51929266b062ead7a4cdcd0f08b": "0x00000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c8"
  reverts_with: "0x23455ba1"
  says: the same valid bind reverts 0x23455ba1 once the account already has a bound wallet
  for: [notes]
- id: change-ok
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xbfa04363111111111111111111111111111111111111111111111111111111111111111100000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000412b4728211ed6572f964b401723e0160be8ea16bc00df1597d8061096d7d17333720e4e83b230bdf2ba9a1414c50e24e9e85d871373037d87d882430b057878701b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dabd5ab9cfd73b64fcd5702745a9045887c980a512f9b3f24890f32775f33cb8119da3d734ab932ee95ab5f22261f3d5e76900377c89351737d66afb5b255c941c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x5445ff3cfff7e794ddec5069422b71429c72c8a7":
      stateDiff:
        "0xef7cb22f2dfd7733a3f2a30d2a5c86511f1dd51929266b062ead7a4cdcd0f08b": "0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0x3eaabfacbcd0b91fc8b2264267784effa152bcd0ae18c28a9924d0385d593b0c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: with wallet 0xf39f… bound in slot 9, the change 0xbfa04363 succeeds while paused when it and the new wallet sign
  for: [what, evidence-1, evidence-2, justification, action]
- id: change-without-old-wallet
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xbfa04363111111111111111111111111111111111111111111111111111111111111111100000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041dabd5ab9cfd73b64fcd5702745a9045887c980a512f9b3f24890f32775f33cb8119da3d734ab932ee95ab5f22261f3d5e76900377c89351737d66afb5b255c941c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dabd5ab9cfd73b64fcd5702745a9045887c980a512f9b3f24890f32775f33cb8119da3d734ab932ee95ab5f22261f3d5e76900377c89351737d66afb5b255c941c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x5445ff3cfff7e794ddec5069422b71429c72c8a7":
      stateDiff:
        "0xef7cb22f2dfd7733a3f2a30d2a5c86511f1dd51929266b062ead7a4cdcd0f08b": "0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0x3eaabfacbcd0b91fc8b2264267784effa152bcd0ae18c28a9924d0385d593b0c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0xf42e6ed0"
  says: the same change with the bound wallet's signature replaced by the new wallet's reverts 0xf42e6ed0
  for: [what, evidence-1, justification]
- id: refund-signed
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xd2ef24472222222222222222222222222222222222222222222222222222222222222222333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004185c9b836d9ec1875e2feff5647dd076446a42641bed9166d63250c014196a0fe57448a427d6b464515f3f7c251a2bc51b52a95a4ba9f9abd43a7b741a780d5b71b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x5445ff3cfff7e794ddec5069422b71429c72c8a7":
      stateDiff:
        "0xef7cb22f2dfd7733a3f2a30d2a5c86511f1dd51929266b062ead7a4cdcd0f08b": "0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96b": "0x1111111111111111111111111111111111111111111111111111111111111111"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96c": "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96d": "0x000000030000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96e": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96f": "0x8000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x4e487b710000000000000000000000000000000000000000000000000000000000000011"
  says: a refund 0xd2ef2447 signed by the payment account's wallet 0xf39f… passes the signature and stops at a planted overflow
  for: [what, evidence-1, evidence-2, justification]
- id: refund-other-key
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  from: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  data: "0xd2ef24472222222222222222222222222222222222222222222222222222222222222222333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b18cfc300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a1dc8ca582b22dbb060578c749c5efabb8af171c085ae2ff3b641c7b8158dd9848a5c80e245176c99cdae9a547f97532077d4f365f4700cb5cf88f033b81a0861c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x5445ff3cfff7e794ddec5069422b71429c72c8a7":
      stateDiff:
        "0xef7cb22f2dfd7733a3f2a30d2a5c86511f1dd51929266b062ead7a4cdcd0f08b": "0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96b": "0x1111111111111111111111111111111111111111111111111111111111111111"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96c": "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96d": "0x000000030000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96e": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x59e58ae9bc4be1d3e8832a400b5d61e4720d50b6b3e3a935c912827ffe36f96f": "0x8000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xf42e6ed0"
  says: the same refund signed by another key reverts 0xf42e6ed0 before the overflow
  for: [what, evidence-1, justification]
- id: paused
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block; the signed calls above run anyway
  for: [evidence-2, notes]
- id: controller
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: controller()(address)
  is: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  says: the controller, the only sender the signed calls accept
  for: [evidence-2, notes]
- id: controller-gate
  bytecode: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  has: "60005416330361053157"
  says: the signed call 0xdb91eca0 (pc 0x0345) reverts unless the caller is the address in slot 0, the controller
  for: [evidence-2, notes]
- id: controller-nonce
  nonce: "0xa54a35167319ec720ca9bf3379e653b9eedaf62d"
  is: 0
  says: the controller has never sent a transaction, so no signed call has run
  for: [notes]
- id: delay
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: WALLET_CHANGE_DELAY()(uint256)
  is: 172800
  says: the wallet-change delay is 172,800 seconds, two days
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x5445ff3cfff7e794ddec5069422b71429c72c8a7"]
  is: 0
  says: the hub holds no USDC, the token its USDC() getter names
  for: [notes]
- id: usdt-held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x5445ff3cfff7e794ddec5069422b71429c72c8a7"]
  is: 0
  says: the hub holds no USDT, the token its USDT() getter names
  for: [notes]
- id: admin
  call: "0x5445ff3cfff7e794ddec5069422b71429c72c8a7"
  fn: admin()(address)
  is: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
  says: the admin, the address in slot 1
  for: [notes]
- id: admin-code
  code: "0xce719eecc3385a5db5e2680a13be3d42118e2417"
  is: empty
  says: the admin's account has no code today
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L6
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what, justification]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Simulated calls show refund and wallet change need the stored wallet's ECDSA signature; only the tail at 0x2f9d writes slot 9; non-controller senders revert 0x369e9835; no ERC-1271"
  claims: "8e7b6734d4c8c97217efcec306f100627650d86a7579791cfb56faec1e607bab"
related: []
---

## What happens

This unverified payments hub binds a wallet to each account. Refunds on that account's payments and any change of its
wallet need an ECDSA signature from the bound wallet. If that wallet's account takes real code first, both stop for
the account until it rotates, which it can no longer do.

## Evidence

- The [code](https://etherscan.io/address/0x5445ff3cfff7e794ddec5069422b71429c72c8a7#code) recovers with ecrecover
  over the personal-sign prefix and compares the result with the account's bound wallet in refunds and wallet changes.
- Only the [controller](https://etherscan.io/address/0xa54a35167319ec720ca9bf3379e653b9eedaf62d) submits signed calls;
  `paused()` is true at block 26,590,000, but the signed calls do not check it.

## Reviewer notes

### Mechanism

The routine at 0x3028 checks a 65-byte signature, hashes the personal-sign prefix over the caller's digest, recovers
with ecrecover and reverts 0xf42e6ed0 unless the result equals the address its caller passes. Four entry points,
all callable only by the controller, reach it. 0xa2ed966d binds a first wallet to an account and 0xdb91eca0 records a
pending wallet; both compare with the wallet named in the call. 0xbfa04363 changes a bound wallet and needs two
signatures: the bound wallet's from mapping slot 9, then the new wallet's, before the shared tail writes slot 9.
0xd2ef2447 refunds on a payment (mapping slot 5): it looks up the payment's account, compares with that account's
wallet in slot 9 (the pending wallet of slot 7 when none is bound), then writes a record in slot 12, which
refunds(bytes32) reads. Slot 9 is written only by that tail, and the first bind refuses an account that has a wallet,
so nothing replaces a bound wallet without its signature. A bound wallet that moves its account to code ends refunds
and wallet changes for that account. The wallet is a key the hub stores and trusts, so the pattern is the stored
signer's rotation notice; the bind paths (wallet named in the call) only let an account register.

### Checks

- eth_getCode at block 26,590,000: 12,910 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no
  DELEGATECALL and no upgrade selector; not an EIP-1167 clone. Sourcify/Blockscout: not verified.
- Disassembly: only pc 0x03b5 and 0x0a71 jump to 0x3028; 0x03b4 is entered from 0xdb91eca0, 0xd2ef2447 (pc 0x06e4)
  and the shared tail at 0x2edd (from 0xa2ed966d and 0xbfa04363). The writes to mapping slot 9 sit in that tail only.
- Simulated at the block with test keys 0xf39f… and 0x7099…: bind and wallet change succeed while paused; the refund
  passes the signature and stops at a planted overflow; each with another key reverts 0xf42e6ed0.
- paused() reads slot 16 byte 0; the signed calls read only byte 1 (a reentrancy lock). Admin 0xce71…2417 and
  controller 0xa54a…f62d have no code; the controller's nonce is 0, so no signed call has run.
- USDC and USDT balanceOf the hub: 0. WALLET_CHANGE_DELAY() is 172,800 seconds.
- Ruled out: an admin or controller reset of a bound wallet; none writes slot 9.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).
- 2026-12-12: question settled by disassembly and simulated calls: refunds and wallet changes compare with the
  account's stored wallet, binds with the wallet named in the call; the signed calls do not check the pause, so the
  earlier "dormant while paused" reading is withdrawn (task #1637).
