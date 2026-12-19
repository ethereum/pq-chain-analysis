---
id: contract-f64ee448-fixed-signer
format: 2
title: This Safe module's signed USDT spends stop if its signer key takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer key takes real code; the Safe's owners can enable a module with another key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the signer key takes real code, have the Safe enable a module with another signer and disable this one.
evidence_level: bytecode
checks:
- id: getter
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: signer()(address)
  is: "0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf"
  says: signer is 0x35b2b160c2738c862fd69ebc8d62793fa4cc8ddf
  for:
  - what
  - evidence-1
- id: entry
  selector: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  fn: pay(uint256)
  says: pay(uint256) is in the runtime
  for:
  - what
- id: prec
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: cmp
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "7f00000000000000000000000035b2b160c2738c862fd69ebc8d62793fa4cc8ddf6001600160a01b0390811691161415"
  says: a recovered address is compared (EQ) with the signer pushed from code
  for: [evidence-1, what]
- id: ethmsg
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: the runtime carries the Ethereum Signed Message prefix
  for: [what, notes]
- id: safe
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  data: "0x885a1ffa"
  is: "0x00000000000000000000000074bf62789db88662374e95bc373010f4009c1364"
  says: SAFE() is the 2-of-3 Safe 0x74bf...1364
  for: [what, evidence-1]
- id: exec
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "63468721a7"
  says: the signed entries reach the Safe's execTransactionFromModule
  for: [what, evidence-1]
- id: module-check
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "632d9ad53d"
  says: the signed entries ask the Safe isModuleEnabled
  for: [evidence-3, notes]
- id: agg-swap
  bytecode: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  has: "6307ed2379"
  says: the signed entries call an aggregator swap(address,(...),bytes)
  for: [what]
- id: enabled
  call: "0x74bf62789db88662374e95bc373010f4009c1364"
  data: "0x2d9ad53d000000000000000000000000f64ee448f536181ebf691549a5cd5ace2482deab"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the Safe has enabled this module at the block
  for: [evidence-3, what]
- id: threshold
  call: "0x74bf62789db88662374e95bc373010f4009c1364"
  data: "0xe75235b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the Safe needs 2 owner signatures
  for: [justification, action]
- id: limit
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  data: "0x39d7f76e"
  is: "0x00000000000000000000000000000000000000000000000000000000004c4b40"
  says: spendingLimit() in USDT units
  for: [evidence-3]
- id: spent
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  data: "0x7ab71b7a"
  is: "0x00000000000000000000000000000000000000000000000000000000000f1b30"
  says: spent() in USDT units
  for: [evidence-3]
- id: usdt
  call: "0xf64ee448f536181ebf691549a5cd5ace2482deab"
  data: "0xc54e44eb"
  is: "0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  says: USDT() is Tether USD
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module executes from the Safe only on the fixed signer's signature; enabled at the block, 0.99 of 5 USDT spent"
  claims: "d633202d6527df2b90e3227efaae1a77b2bf76a31b715b3a79c7f2bd1cc431d4"
related: []
---

## What happens

This Safe module spends its Safe's USDT up to a limit, through an aggregator swap, whenever anyone submits an order its fixed signer signed. If that key takes real code, the module stops; the Safe's owners still act directly. The Safe has enabled it.

## Evidence

- [0xaf821a3a and 0x2fb8f03f](https://etherscan.io/address/0xf64ee448f536181ebf691549a5cd5ace2482deab#code) compare the recovered signer with the fixed 0x35b2...8ddf, then execute from the Safe 0x74bf...1364 as a module.
- Neither entry checks its caller; the [Safe](https://etherscan.io/address/0x74bf62789db88662374e95bc373010f4009c1364) needs 2 of its 3 owners to act directly or change its modules.
- [The Safe](https://etherscan.io/address/0x74bf62789db88662374e95bc373010f4009c1364) has enabled this module; the module's spending limit is 5 USDT, 0.99 spent.

## Reviewer notes

### Mechanism

Both entries hash an Ethereum signed message, recover it through OpenZeppelin's tryRecover and require the signer pushed from code. They then check the Safe's isModuleEnabled, read the gateway 0x3114e048, and execute from the Safe with execTransactionFromModule, including an aggregator swap through 0x1111...2a65, counted against spendingLimit. No CALLER check exists in the runtime, so any submitter carries a signed order. The signer 0x35b2 is not one of the Safe's owners; the Safe's owners can do the same by a Safe transaction, which is another party's act, so the module's service stops for its signer's orders. The Safe has enabled it; 0.99 of its 5 USDT limit is spent.

### Checks

- eth_getCode at block 26,590,000: 11,561 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf64ee448f536181ebf691549a5cd5ace2482deab: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the comparison with the fixed signer is read; the signed entries are 0xaf821a3a and 0x2fb8f03f, not pay(uint256).
- Third reading, from the runtime and reads at block 26,590,000; each comparison site walked back to its entry.
- Same code and signer as contract-cdc084a6; both modules serve the same Safe and investor 0xfb48488d.
- Not read: the signer key's code; the card claims nothing about it.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the recovered address is compared with the fixed signer in 0xaf821a3a and 0x2fb8f03f; what they move is still open.
- 2026-12-11: third reading (#1548): the entries spend the Safe's USDT as a module; the Safe's direct act is another party's; questions settled; awaits the node re-check.
