---
id: contract-bd399dae-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its three signers' accounts have real code"
status: candidate
severity: CRITICAL
justification: Payouts and new signers both need two of three signers; nobody else can pay, replace them or upgrade.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: signerList()(address[])
  is:
  - "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  - "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  - "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  says: three signer addresses are stored
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: threshold
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: threshold()(uint256)
  is: 2
  says: two of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-1
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: signer 1 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-2
  code: "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  is: empty
  says: signer 2 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-3
  code: "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  is: empty
  says: signer 3 is an account without code
  for:
  - evidence-1
  - notes
- id: ecrecover
  bytecode: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on a 65-byte signature
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  selector: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for:
  - what
  - notes
- id: pay-unsigned
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: the payout is refused without signatures
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pay-anyone
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd399daed129fb4aa4c39953822af8af856821e0":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the threshold set to zero, the same stranger's payout (of 0 USDC) goes through: signatures are its only gate"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pay-guardian
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian is refused the same payout
  for:
  - justification
  - notes
- id: new-signers-unsigned
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: a new signer list is refused without signatures
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: new-signers-anyone
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd399daed129fb4aa4c39953822af8af856821e0":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the stored threshold set to zero the same new list is accepted: the same signatures are its only gate"
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: new-signers-guardian
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian cannot store a new signer list
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: guardian
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian
  for:
  - admin
  - evidence-3
  - notes
- id: guardian-pause
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the guardian can pause the vault
  for:
  - admin
  - notes
- id: no-upgrade
  selector: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
  - evidence-3
  - justification
  - notes
  - upgradeable
- id: no-impl
  storage: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: no-proxy-admin
  storage: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: no-beacon
  storage: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: deposit
  selector: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: deposit(bytes32,address,uint256)
  says: users of the vault pay in with deposit
  for:
  - what
  - notes
- id: payout-usdc
  tx: "0x53fc82afb1d5e20b627a9a74a8bd0e2f7ad5cccb7213543fb8c788a71e5bb9de"
  to: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  ok: true
  says: a real payout of USDC by this function
  for:
  - evidence-2
  - notes
- id: payout-eth
  tx: "0xa7529666cffc45c3fdf80edafe6112aea44edcab7b7ee4373cce890b8b86d06b"
  to: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  ok: true
  says: a real payout of ETH by this function
  for:
  - evidence-2
  - notes
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xbd399daed129fb4aa4c39953822af8af856821e0"
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: takes-usdc
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: assets(uint256)(address)
  args:
  - 0
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the vault takes USDC
  for:
  - notes
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xbd399daed129fb4aa4c39953822af8af856821e0"
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/2c6b1b1fe9ae8f3faf2eb096ee77e285ba4c5d2c/self-replacing-signers/README.md
  says: every function of the vault, whether it needs signatures, and whether it calls out
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L494
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for:
  - notes
- id: deposit-callers
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x11b6c2eeb49048ea3cd677b646500a4934ed6cd639a4a8c47372674fed5ab3fb": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x539c548e62743856e0d76d95f4b875de84d00a138d570376c6e498adfd4024ff": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: a stranger given 1 USDC, who allows the vault to take it, can deposit it
  for:
  - what
  - notes
- id: deposit-needs-callers
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0xa5fa8d2b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008408c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002845524332303a207472616e7366657220616d6f756e74206578636565647320616c6c6f77616e636500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "without the caller's own balance and allowance the same deposit fails: the tokens are the caller's"
  for:
  - what
  - notes
- id: size
  code: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  is: contract
  bytes: 17629
  says: this vault's code is 17,629 bytes
  for: [notes]
- id: size-a
  code: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  is: contract
  bytes: 17680
  says: contract-4d8710f7's code is 17,680 bytes
  for: [notes]
- id: size-b
  code: "0x4dd1cfb0253442fbca5b8a09ad256d4d7dc4c552"
  is: contract
  bytes: 17680
  says: contract-4dd1cfb0's code is 17,680 bytes
  for: [notes]
- id: no-upgrade-to
  selector: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-owner
  selector: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
sources:
- who: skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault takes deposits and pays out only on ECDSA signatures of two of its three signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0#readContract), all accounts without code, and needs two of them.
- [Its code](https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0#code) refuses a [payout](https://etherscan.io/tx/0x53fc82afb1d5e20b627a9a74a8bd0e2f7ad5cccb7213543fb8c788a71e5bb9de) without signatures and checks nothing about who sends it.
- A new signer list needs the same signatures, the [guardian](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can't store one, and the code has no upgrade.

## Reviewer notes

### Mechanism

Unverified code, read from the 17,629-byte runtime. The payout (0x07a1d61d) checks a deadline, an unused id and the asset's limits, recovers each signature with the ecrecover precompile, matches it to a stored signer by the bits of a bitmap and needs two. The signer list changes only in 0xcab80044, on the same check (`new-signers-unsigned`, `new-signers-anyone`). An abstract run of every branch (check `search`) finds that the functions that skip ecrecover only bring money in (deposit, and sweep, which moves an order's deposit into the vault), pause, or set limits. The runtime holds no DELEGATECALL, CALLCODE or SELFDESTRUCT.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave one, below two. Its code could vouch only in a transaction that runs it first, and whoever waits for a payout can't make it. The code shows no gate that limits the payout to the signers, so the amended text doesn't cover it.

### Checks

- Whose money it takes: deposit pulls the caller's own tokens and anyone may call it (`deposit-callers`, `deposit-needs-callers`), so by design the vault holds what others paid in.
- Header facts: this address alone, at block 26,590,000.
- Its code is 17,629 bytes, another compile than contract-4d8710f7 and contract-4dd1cfb0, which have 17,680 each (`size`, `size-a`, `size-b`).
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"): CRITICAL. That it holds nothing at the block doesn't lower it.
- The guardian can pause and set limits, but can't pay out or name a signer.
- Who loses: whoever deposited. The vault records no names; `whose` stays empty because it holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the re-key entry is 0xcab80044, signed by the current quorum (not the guardian); the shared signer set is a fact, not a question; question closed.
- 2026-12-29: back from fixed/ (the census on #6053): only its own signers' signatures replace a signer. INFORMATIONAL to CRITICAL; the old confirmations are removed.
- 2026-12-29: the question on whose deposits it takes is answered from the code; `copies` stays 1 until the list of the family is on main (#6301).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
