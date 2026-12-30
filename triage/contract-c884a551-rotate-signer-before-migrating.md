---
id: contract-c884a551-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its four signers' accounts have real code"
status: candidate
severity: CRITICAL
justification: Payouts and new signers both need three of four signers; nobody else can pay, replace them or upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  code: bytecode
  code_url: https://etherscan.io/address/0xc884a55146d8aac61982bab13bb505dbc7b8d3cc#code
  copies: 11
  family: 9869e9cf792e2f7920cacc188e65a91d
  upgradeable: 'no'
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: signers
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: signerList()(address[])
  is:
  - "0x6cf409702a788df8463a3d54ab5f3f792d907478"
  - "0x93b9c646213536eba7ac080a44c2247563fccd8b"
  - "0x10d640cc762248235b4f1751ae5aa96267c53ccb"
  - "0x938504cc7be070f96d6d3549f55a4432afacb4d9"
  says: four signer addresses are stored
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: threshold
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: threshold()(uint256)
  is: 3
  says: three of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-1
  code: "0x6cf409702a788df8463a3d54ab5f3f792d907478"
  is: empty
  says: signer 1 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-2
  code: "0x93b9c646213536eba7ac080a44c2247563fccd8b"
  is: empty
  says: signer 2 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-3
  code: "0x10d640cc762248235b4f1751ae5aa96267c53ccb"
  is: empty
  says: signer 3 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-4
  code: "0x938504cc7be070f96d6d3549f55a4432afacb4d9"
  is: empty
  says: signer 4 is an account without code
  for:
  - evidence-1
  - notes
- id: ecrecover
  bytecode: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on a 65-byte signature
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  selector: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for:
  - what
  - notes
- id: pay-unsigned
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x66cadbb4"
  says: the payout is refused without signatures
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pay-anyone
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the threshold set to zero, the same stranger's payout goes through: signatures are its only gate"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pay-guardian
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian is refused the same payout
  for:
  - justification
  - notes
- id: new-signers-unsigned
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc":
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
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian
  for:
  - admin
  - evidence-3
  - notes
- id: guardian-pause
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the guardian can pause the vault
  for:
  - admin
  - notes
- id: no-upgrade
  selector: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  storage: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  storage: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  storage: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: deposit-callers
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x11b6c2eeb49048ea3cd677b646500a4934ed6cd639a4a8c47372674fed5ab3fb": "0x00000000000000000000000000000000000000000000000000000000000f4240"
        "0x1b0d80d1059bcf0ca2177d2fc0dac25eed8a41232204d42ed22fa49cd486b4d7": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: a stranger given 1 USDC, who allows the vault to take it, can deposit it
  for:
  - what
  - notes
- id: deposit-needs-callers
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  data: "0xd954863c1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: transfer amount exceeds allowance
  says: "without the caller's own balance and allowance the same deposit fails: the tokens are the caller's"
  for:
  - what
  - notes
- id: deposit
  selector: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: deposit(bytes32,address,uint256)
  says: users of the vault pay in with deposit
  for:
  - what
  - notes
- id: payout-usdc
  tx: "0xc21588494ff3dd82b8cbf575720ea32d4680cfcf92f3cda3df7fab2ff4dbe98a"
  to: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  ok: true
  says: a real payout of USDC by this function
  for:
  - evidence-2
  - notes
- id: payout-usdt
  tx: "0x1711fa4a87a57bd3c11dab5b45b204960ca71a5ea6d992414990b1c1238de974"
  to: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  ok: true
  says: a real payout of USDT by this function
  for:
  - evidence-2
  - notes
- id: payout-usdg
  tx: "0x63a397aca8bab755ce633fc609e263c22ba9e2b715d98bb98a31791b32f2c6d2"
  to: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  ok: true
  says: a real payout of USDG by this function
  for:
  - evidence-2
  - notes
- id: payout-eth
  tx: "0x19c3c65de8d878e36ee2d9cdb43c7817244f579595aee46021df65c36105c53e"
  to: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  ok: true
  says: a real payout of ETH by this function
  for:
  - evidence-2
  - notes
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: takes-usdc
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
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
  - "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: takes-usdt
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: assets(uint256)(address)
  args:
  - 1
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the vault takes USDT
  for:
  - notes
- id: holds-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  is: 0
  says: the vault holds no USDT at the block
  for:
  - notes
- id: takes-usdg
  call: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: assets(uint256)(address)
  args:
  - 2
  is: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  says: the vault takes USDG
  for:
  - notes
- id: holds-usdg
  call: "0xe343167631d89b6ffc58b88d6b7fb0228795491d"
  fn: balanceOf(address)(uint256)
  args:
  - "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  is: 0
  says: the vault holds no USDG at the block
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
- id: replay-eip8151
  replay: "0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da"
  run: eip8151
  ok: true
  says: the same code still pays out under EIP-8151 with the signer a key
  for:
  - what
  - notes
- id: replay-code
  replay: "0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da"
  run: eip8151_signer_code
  ok: false
  says: the same code reverts under EIP-8151 with real code at a signer
  for:
  - what
  - notes
- id: replay-delegated
  replay: "0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da"
  run: eip8151_signer_delegated
  ok: true
  says: the same code still recovers a signer that holds an EIP-7702 delegation
  for:
  - what
  - notes
- id: no-upgrade-to
  selector: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-owner
  selector: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0xc884a55146d8aac61982bab13bb505dbc7b8d3cc"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault takes deposits and pays out only on ECDSA signatures of three of its four signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked.

## Evidence

- The vault names [four signers](https://etherscan.io/address/0xc884a55146d8aac61982bab13bb505dbc7b8d3cc#readContract), all accounts without code, and needs three of them.
- [Its code](https://etherscan.io/address/0xc884a55146d8aac61982bab13bb505dbc7b8d3cc#code) refuses a [payout](https://etherscan.io/tx/0xc21588494ff3dd82b8cbf575720ea32d4680cfcf92f3cda3df7fab2ff4dbe98a) without signatures and checks nothing about who sends it.
- A new signer list needs the same signatures, the [guardian](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can't store one, and the code has no upgrade.

## Reviewer notes

### Mechanism

Unverified code, read from the 12,236-byte runtime. The payout (0x07a1d61d) checks a deadline, an unused id and the asset, recovers each signature with the ecrecover precompile, matches it to a stored signer by the bits of a bitmap and needs three. The signer list changes only in 0xcab80044, on the same check (`new-signers-unsigned`, `new-signers-anyone`). An abstract run of every branch (check `search`) finds that the functions that skip ecrecover only bring money in (deposit, and sweep, which moves an order's deposit into the vault) or pause. The runtime holds no DELEGATECALL, CALLCODE or SELFDESTRUCT.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave two, below three. Its code could vouch only in a transaction that runs it first, and whoever waits for a payout can't make it. The code shows no gate that limits the payout to the signers, so the amended text doesn't cover it.

### Checks

- Header facts: this address alone, at block 26,438,999. 11 addresses run this code; each in use is its own finding.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"): CRITICAL. That it holds nothing at the block doesn't lower it.
- The guardian can pause, but can't pay out or name a signer.
- Whose money it takes: deposit pulls the caller's own tokens and anyone may call it (`deposit-callers`, `deposit-needs-callers`), so by design the vault holds what others paid in.
- The replay is a payout of another address with this code: it passes under EIP-8151, reverts with real code at a signer, and passes with a delegation there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: anyone may send the payout and the signer-set update, so the signers send them and vouch for each other.
- 2026-12-29: back from fixed/ (the census on #6053): only its own signers' signatures replace a signer. INFORMATIONAL to CRITICAL; the old confirmations are removed.
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
