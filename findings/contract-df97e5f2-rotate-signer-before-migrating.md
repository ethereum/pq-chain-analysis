---
id: contract-df97e5f2-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its three signers' accounts have real code"
status: confirmed
severity: CRITICAL
justification: Payouts and new signers both need two of three signers; nobody else can pay, replace them or upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#code
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 129
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers-call
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  fn: signerList()(address[])
  is:
  - "0x2D9AdbE827b8501DFb71e1b740f443cf38337b83"
  - "0x5B1eA69c8d8e909d6BeD3E2363cAe89614C1f78f"
  - "0x8972724215d38e6b8bd3b82b4737221F9945aF34"
  says: three signers are stored at the block
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: threshold
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  fn: threshold()(uint256)
  is: 2
  says: the threshold is two signatures
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer0-code
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: signer1-code
  code: "0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f"
  is: empty
  says: the second stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: signer2-code
  code: "0x8972724215d38e6b8bd3b82b4737221f9945af34"
  is: empty
  says: the third stored signer has no code at the block
  for:
  - evidence-1
  - notes
- id: ecrecover
  bytecode: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery call gives the ecrecover precompile all remaining gas
  for:
  - what
  - evidence-2
  - notes
- id: signer-match
  bytecode: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  has: 9190915250612b1a92505050565b6001600160a01b0316145b
  says: each signature is recovered by the ECDSA helper and must equal the stored signer
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  bytecode: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - what
  - notes
- id: update-writes
  bytecode: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  has: 60016124698382613b3d565b505f805460ff9092166101000261ff0019909216919091179055
  says: the update writes the new signer list to slot 1 and the new threshold to slot 0
  for:
  - evidence-3
  - notes
- id: pay-unsigned
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the threshold set to zero, the same stranger's payout (of 0 USDC) goes through: signatures are its only gate"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: new-signers-unsigned
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb":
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
- id: pay-guardian
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian is refused a payout without signatures
  for:
  - justification
  - notes
- id: new-signers-guardian
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian
  for:
  - admin
  - evidence-3
  - notes
- id: guardian-pause
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the guardian can pause the vault
  for:
  - admin
  - notes
- id: no-owner
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0x8da5cb5b"
  reverts: true
  says: owner() does not answer at the block
  for:
  - notes
- id: no-admin
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0xf851a440"
  reverts: true
  says: admin() does not answer at the block
  for:
  - notes
- id: paused
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: no-upgrade
  selector: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  storage: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  storage: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  storage: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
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
  selector: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  fn: deposit(bytes32,address,uint256)
  says: the vault is paid in with deposit
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
- id: deposit-callers
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x11b6c2eeb49048ea3cd677b646500a4934ed6cd639a4a8c47372674fed5ab3fb": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x091ca32e9f343d89358982e8408599cf6205462d4590935d000694cf2756f0d2": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: a stranger given 1 USDC, who allows the vault to take it, can deposit it
  for:
  - what
  - notes
- id: deposit-needs-callers
  call: "0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0xa5fa8d2b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008408c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002845524332303a207472616e7366657220616d6f756e74206578636565647320616c6c6f77616e636500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "without the caller's own balance and allowance the same deposit fails: the tokens are the caller's"
  for:
  - what
  - notes
- id: paid-back
  tx: '0x7f3aa43144cb5ba0efca8c2a41d8b990a3bbcde059facb68f27a7f6d664ebf4b'
  to: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  ok: true
  says: "a signed payout sends the 40 USDC back to the deployer the next day"
  for: [whose, evidence-2, notes]
- id: funded-1
  tx: '0x0ac0f571f88666368be684e9fa225b771659ec96243994ad3caa4a04caaf0094'
  to: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  ok: true
  says: "the contract's deployer sends 40 USDC to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-2
  tx: '0xd869b25a52d7bf5cb93198f7d4ebb1eca84c31384063ee810e507ef8ba4b1806'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: "the contract's deployer sends 40 USDT to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-3
  tx: '0xf1c1a8de0156e036cf57c9a799c6245a1d4d8fa49f5cab66aca7d07ff5c08ea3'
  to: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  ok: true
  says: "the contract's deployer sends 40 USDG to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-4
  tx: '0x79ddf0541f6de38b68cdb615ed05911efbf23aec2b3b2ecd48e865f7cd346bce'
  to: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  ok: true
  says: "the contract's deployer sends 40 USD1 to a deposit address, which passes it on here"
  for: [whose, notes]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"]
  is: "40000000"
  says: the vault holds 40 USDC at the block
  for: [what, notes]
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"]
  is: "40000000"
  says: the vault holds 40 USDT at the block
  for: [what, notes]
- id: holds-usdg
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: balanceOf(address)(uint256)
  args: ["0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"]
  is: "40000000"
  says: the vault holds 40 USDG at the block
  for: [what, notes]
- id: holds-usd1
  call: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  fn: balanceOf(address)(uint256)
  args: ["0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"]
  is: "40000000000000000000"
  says: the vault holds 40 USD1 at the block
  for: [what, notes]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb"]
  is: "5000000000000000"
  says: the vault holds 0.005 ETH at the block
  for: [notes]
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/3ffbf6d19d27b772e6322f8c17c2b431ddeb24c3/self-replacing-signers/README.md
  says: every function of the vault, whether it needs signatures, and whether it calls out
  for: [what, justification, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c0e8-cc0e-7663-9f38-8bbf63076e0a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Threshold 2 of 3, no upgrade or admin; pay/new-signer calls refuse without signatures and pass only with threshold zeroed; holds 40 each of four tokens plus 0.005 ETH; guardian can only pause."
  claims: "01f1a841ab63076ff7ab3807c80e5422b0e0ca867a0606d963f7e0242c1be19f"
related: []
---

## What happens

This vault takes deposits and pays out only on ECDSA signatures of two of its three signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked.

## Evidence

- The vault names [three signers](https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#readContract), all accounts without code, and needs two of them.
- [Its code](https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#code) refuses a [payout](https://etherscan.io/tx/0x7f3aa43144cb5ba0efca8c2a41d8b990a3bbcde059facb68f27a7f6d664ebf4b) without signatures and checks nothing about who sends it.
- A new signer list needs the same signatures, the [guardian](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can't store one, and the code has no upgrade.

## Reviewer notes

### Mechanism

At block 26,438,999 the address is a 15,442-byte contract with no proxy or delegation. Selector 0x07a1d61d decodes (uint256 id, address asset, address recipient, uint256 amount, uint64 deadline, uint256 bitmap, bytes[] signatures). It rejects a used id, expired deadline, disabled asset and over-limit amount, builds an EIP-712 digest (typehash 0x26f8ac19... over id, asset, recipient, amount and deadline), then loops over the signers in slot 1: for each set bit of the bitmap it calls ECDSA.recover(digest, signatures[i]) and requires the result to equal signerList[i]; the matched count must reach threshold 2 from slot 0 bits 8-15. It marks the id used, adds the amount to spent, emits Paid(bytes32,address,address,uint256), and sends the asset (ERC20 transfer) or ETH to the recipient. The ecrecover call at 0x3001 forwards all GAS. The signer list changes only in 0xcab80044, on the same check. An abstract run of every branch (check `search`) finds that the functions that skip ecrecover only bring money in (deposit and sweep) or pause.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave one, below two. Its code could vouch only in a transaction that runs it first, and whoever waits for a payout can't make it. No gate limits the payout to the signers, so the amended text doesn't cover it.

### Checks

- Whose money it takes: deposit pulls the caller's own tokens and anyone may call it (`deposit-callers`, `deposit-needs-callers`), so by design the vault holds what others paid in.
- Header facts: this address alone, at block 26,438,999.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. What it holds doesn't change that.
- It holds 40 each of USDC, USDT, USDG and USD1 (`holds-usdc` and the three after it). The deployer sent them (`funded-1` to `funded-4`) and a signed payout returned the USDC the next day (`paid-back`): `whose` is operator.
- The guardian can pause, but can't pay out or name a signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only signatures of the signers themselves change the set, and the signed payout takes a call from any sender. Moved from `fixed/` to `triage/`.
- 2026-12-28: `whose` is filled from the transfers (the census on #6181).
- 2026-12-29: INFORMATIONAL to CRITICAL, liveness to funds-locked (the census on #6053, 02:17 and 03:48): the same code as contract-fe5b2c60; only its own signers replace a signer, and nobody can upgrade it. The question is answered by how deposit works, and the old confirmations are removed (#6034).
