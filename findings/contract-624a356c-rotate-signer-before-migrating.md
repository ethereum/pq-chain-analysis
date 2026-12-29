---
id: contract-624a356c-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its four signers' accounts have real code"
status: confirmed
severity: CRITICAL
justification: Payouts and new signers both need three of four signers; nobody else can pay, replace them or upgrade.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x624a356c6c44f4fa2a0f8db409138db7f46cd201#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  whose:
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  fn: signerList()(address[])
  is:
  - "0xc8b16f19767d7773e8e5b6cf793c1d62adaa1fc4"
  - "0xa997aafc5f07fc9355cf31a9da9dbcf198be793a"
  - "0x516b15cee6c6a8096ae19d8093842b6be63acf47"
  - "0x9363827740d738072e2eed271204f3b0232680a3"
  says: four signer addresses are stored
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: threshold
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  fn: threshold()(uint256)
  is: 3
  says: three of them must sign
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-1
  code: "0xc8b16f19767d7773e8e5b6cf793c1d62adaa1fc4"
  is: empty
  says: signer 1 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-2
  code: "0xa997aafc5f07fc9355cf31a9da9dbcf198be793a"
  is: empty
  says: signer 2 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-3
  code: "0x516b15cee6c6a8096ae19d8093842b6be63acf47"
  is: empty
  says: signer 3 is an account without code
  for:
  - evidence-1
  - notes
- id: signer-4
  code: "0x9363827740d738072e2eed271204f3b0232680a3"
  is: empty
  says: signer 4 is an account without code
  for:
  - evidence-1
  - notes
- id: ecrecover
  bytecode: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on a 65-byte signature
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  selector: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for:
  - what
  - notes
- id: pay-unsigned
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x624a356c6c44f4fa2a0f8db409138db7f46cd201":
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  data: "0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  reverts_with: "0x66cadbb4"
  says: the guardian is refused the same payout
  for:
  - justification
  - notes
- id: new-signers-unsigned
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  data: "0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x624a356c6c44f4fa2a0f8db409138db7f46cd201":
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian
  for:
  - admin
  - evidence-3
  - notes
- id: guardian-pause
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  is: "0x"
  says: the guardian can pause the vault
  for:
  - admin
  - notes
- id: no-upgrade
  selector: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  storage: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  storage: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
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
  storage: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for:
  - what
  - justification
  - evidence-3
  - notes
  - upgradeable
- id: payout-usdc
  tx: "0x8b2550cbe797d4c61053eb787e1441fb7f0f939776779252676761163971de98"
  to: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  ok: true
  says: a real payout of 97 USDC by this function
  for:
  - evidence-2
  - notes
- id: paid-in
  tx: "0xafd0e434ce86e8fbd0f68619b8caf96e3311b6e8bec07b32fc1fe1a4307f19c2"
  to: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  ok: true
  says: "sweep moves an order's 100 USDC into the vault"
  for:
  - notes
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: takes-usdc
  call: "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  fn: assets(uint256)(address)
  args:
  - 0
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the vault takes USDC
  for:
  - what
  - notes
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x624a356c6c44f4fa2a0f8db409138db7f46cd201"
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f8938532f50a5b2e120b3cbb1bd00077236fd492/self-replacing-signers/README.md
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
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c0bf-6cb5-72d2-9813-d2c02a0ae703, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm 4 signers/threshold 3, ecrecover payout and signer change revert unsigned, guardian refused, no upgrade slots/selector, and zero ETH/USDC held."
  claims: "6d3a173d6f0818810724c4f9237fe408c07034ecddf93856e9e039143c1256f2"
related: []
---

## What happens

This vault collects payments of USDC and pays out only on ECDSA signatures of three of its four signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked.

## Evidence

- The vault names [four signers](https://etherscan.io/address/0x624a356c6c44f4fa2a0f8db409138db7f46cd201#readContract), all accounts without code, and needs three of them.
- [Its code](https://etherscan.io/address/0x624a356c6c44f4fa2a0f8db409138db7f46cd201#code) refuses a [payout](https://etherscan.io/tx/0x8b2550cbe797d4c61053eb787e1441fb7f0f939776779252676761163971de98) without signatures and checks nothing about who sends it.
- A new signer list needs the same signatures, the [guardian](https://etherscan.io/address/0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can't store one, and the code has no upgrade.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The payout (0x07a1d61d) checks a deadline, an unused id and the asset's limit, recovers each signature with the ecrecover precompile and needs three of the stored signers. The signer list changes only in 0xcab80044, on the same check. An abstract run of every branch (check `search`) finds that only sweep and setPaused write storage without ecrecover: sweep moves an order's deposit into the vault, and only the guardian can pause. No branch reaches a DELEGATECALL; the byte the scaffold saw is no instruction that runs.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave two, below three. Its code could vouch only in a transaction that runs it first, and whoever waits for a payout can't make it. The code shows no gate that limits the payout to the signers, so the amended text doesn't cover it.

### Checks

- eth_getCode at block 26,732,540: 11,849 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,732,540: no answer
- Sourcify and Etherscan for 0x624a356c6c44f4fa2a0f8db409138db7f46cd201: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. That it holds nothing at the block doesn't lower it.
- Whose money it takes: sweep moves what was paid to an order's address into the vault (`paid-in`), so by design it holds what others paid in.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: filed for #6053.
- 2026-12-29: the question on whose payments it takes is answered from the code; `copies` stays 1 until the list of the family is on main (#6326).
