---
id: tokfivault-4e2c283c-withdrawal-signer
format: 2
title: "One forged key lets anyone withdraw everything from this new token vault"
status: candidate
severity: MEDIUM
justification: "One forged signature takes the pool; the owner can move the money to a new vault with another check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-31
block: 26752100
contract:
  address: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  name: "TokFiVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6a1ee93e3ae0b63c94e3322dc1adad7d19747b40"
value:
  usd: 8
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Open a new vault whose withdrawal check takes post-quantum signatures, and move the money there."
evidence_level: executed
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: signer
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  fn: "signer()(address)"
  is: "0x8b6f33aa614bf2be7a7d1a16d2bd01c7f3b36eea"
  says: "one account signs every withdrawal"
  for: [what, evidence-1]
- id: signer-key
  code: "0x8b6f33aa614bf2be7a7d1a16d2bd01c7f3b36eea"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: takes-all
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  data: "0xff755e4d00000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000044aa2000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000414682f502e02bdcec1e0c93dbe47ae73bbf84a66e19588190535a8b2f1201168d43c8d74c896256d8e8cf071fa246578c19264928f94af051312bbe4bfd5364291b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  override:
    "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  is: "0x"
  says: "with an order signed by a test key in the signer's place, a stranger takes all the USDT"
  for: [what, evidence-2, justification]
- id: takes-eth
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  data: "0xff755e4d00000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000071afd498d000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ec6447dc233a957d4f35534b2e68e20eed48a8bb03a5dbd96b4130b7394253037b71e7a75eb6b38c81191670e0037ced395c72108343a76257cbe81cc33af7a31b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  override:
    "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  is: "0x"
  says: "and all the ETH"
  for: [evidence-2]
- id: wrong-key
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  data: "0xff755e4d00000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000044aa2000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000414682f502e02bdcec1e0c93dbe47ae73bbf84a66e19588190535a8b2f1201168d43c8d74c896256d8e8cf071fa246578c19264928f94af051312bbe4bfd5364291b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  reverts: true
  says: "the same order is refused while the real signer is in place"
  for: [evidence-2, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"]
  is: 4500000
  says: "the vault holds 4.5 USDT"
  for: [notes]
- id: owner-moves
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  data: "0x2fdcfbd20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000071afd498d0000"
  from: "0x6a1ee93e3ae0b63c94e3322dc1adad7d19747b40"
  is: "0x"
  says: "the owner can send everything to another contract"
  for: [justification, action, evidence-3]
- id: owner
  call: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  fn: "owner()(address)"
  is: "0x6a1ee93e3ae0b63c94e3322dc1adad7d19747b40"
  says: "the owner"
  for: [evidence-3]
- id: recover
  source: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  file: TokFiVault.deploy.sol
  line: 114
  has: "ECDSA.recover(digest, signature)"
  says: "the order is checked with ECDSA alone"
  for: [action, notes]
- id: deposit-tx
  tx: "0x8e24d183b8158c845ac2d8d81300751f20ab932a46945c9ebe957c73e1dfbbf5"
  to: "0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c"
  ok: true
  says: "the account that deployed the vault made both deposits so far"
  for: [whose]
---

## What happens

This vault takes deposits of ETH and tokens and pays out on orders signed by one account, an ECDSA key. A quantum attacker who derives that key signs himself an order for everything in it. It is new and holds only its operator's test deposits.

## Evidence

- [One account](https://etherscan.io/address/0x8b6f33aa614bf2be7a7d1a16d2bd01c7f3b36eea) signs every order. It has no code, so it's a plain ECDSA key.
- In simulated calls, a stranger takes all the USDT and all the ETH of [the vault](https://etherscan.io/address/0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c) with orders signed by a test key in the signer's place. With the real signer in place, the order is refused.
- The [owner](https://etherscan.io/address/0x6a1ee93e3ae0b63c94e3322dc1adad7d19747b40) can send everything elsewhere by a call of its own.

## Reviewer notes

### Mechanism

withdraw(orderId, token, amount, deadline, signature) recovers the signer of an EIP-712 order with OpenZeppelin's ECDSA.recover and compares it with signer. Anyone may call it, and the caller gets the money.

The owner can name another signer, which is again an ECDSA key, because the code never asks a signer with code (ERC-1271). It can also move everything out with sendToken.

Rating: the fix is a new vault, to which the owner moves the money. MEDIUM.

### Checks

- eth_getCode at block 26,752,100: 7,327 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,752,100: 0x6a1ee93e3ae0b63c94e3322dc1adad7d19747b40
- Etherscan for 0x4e2c283c9a7985a7f4d8203331e726d6ddb2469c: verified, name TokFiVault
- value at block 26,752,100: 0.00 ETH + 1 priced token = $8
- Whose money: the operator's. The account that deployed the vault made both deposits, 0.002 ETH and 4.5 USDT.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100.
- 2026-12-31: found by the scan of code created or first called since block 26,731,354 (#209).
