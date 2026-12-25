---
id: contract-bf151b7b-signer-key
format: 2
title: "DERI bridge pays claims on one stored key's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key takes all the DERI; the admin multisig can replace the contract's code by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf151b7be7208afb5f13040a2308bb84b55f5044#code
  proxy_of: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x716ca912728505438eeb118db014104cc74e6f0d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set a contract version that checks a post-quantum signature, and stop claims until then."
evidence_level: bytecode
checks:
- id: "pset"
  bytecode: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  has: "5b6000546001600160a01b0316331461027957604051634755657960e01b815260040160405180910390fd5b600180546001600160a01b0319166001600160a01b03"
  says: "setImplementation checks the caller against the admin in slot 0 and overwrites slot 1"
  for: [evidence-2, upgradeable]
- id: "admin"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "admin()(address)"
  is: "0x716Ca912728505438eeb118Db014104CC74E6f0d"
  says: "the admin of the bridge"
  for: [what, justification, evidence-2, upgradeable]
- id: "admins"
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "getAllAdmins()(address[])"
  is: ["0x67bfd33a75d8b17e838bebdaf7e646344936dde6", "0xfaa8e0400317d90d3006ddcc49d94d01661492c0", "0xf89d02465310b1574f2d007ff6d5d3788917bef9", "0xa8e6642e1244b8286254e57eee6354b674e13c67"]
  says: "the admin contract is a multisig with four admins"
  for: [what, justification, evidence-2]
- id: "confirms"
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "numConfirmationsRequired()(uint256)"
  is: "3"
  says: "the multisig needs three confirmations"
  for: [justification, evidence-2]
- id: "signer"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "signer()(address)"
  is: "0x0edCDd8C104691aAF7ed876311b52435E8382d3e"
  says: "the stored signer at the block"
  for: [what, justification, action]
- id: "recover"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "60019060a0016020604051602081039080840390855afa1580156108bf573d6000803e3d6000fd5b5050604051601f1901516002549092506001600160a01b038084169116149050"
  says: "claim calls the ecrecover precompile with all gas and compares the result with the signer in slot 2"
  for: [what, justification, action]
- id: "unauth"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "576f726d686f6c652e636c61696d3a20756e617574686f72697a6564"
  says: "a mismatch reverts with 'Wormhole.claim: unauthorized'"
  for: [what]
- id: "setsigner"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "5b6000546001600160a01b031633146105e557604051634755657960e01b815260040160405180910390fd5b600280546001600160a01b0319166001600160a01b039290921691909117905556"
  says: "setSigner requires the admin in slot 0 as caller and overwrites the signer in slot 2"
  for: [what, justification]
- id: "transfer"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "5b60405163a9059cbb60e01b8152336004820152"
  says: "a valid claim transfers tokens to the caller"
  for: [what]
- id: "token"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "tokenAddress()(address)"
  is: "0xA487bF43cF3b10dffc97A9A744cbB7036965d3b9"
  says: "the token the bridge pays out"
  for: [what]
- id: "mintburn"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "allowMintBurn()(bool)"
  is: "false"
  says: "claims pay from the bridge's balance rather than minting"
  for: [notes]
- id: "held"
  call: "0xa487bf43cf3b10dffc97a9a744cbb7036965d3b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbf151b7be7208afb5f13040a2308bb84b55f5044"]
  is: 59511702811111879684347211
  says: "the bridge holds about 59.5 million DERI"
  for: [what]
- id: "tx"
  tx: "0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90"
  to: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  ok: true
  says: "a real claim sent directly to the bridge"
  for: [evidence-1]
- id: "pfallback"
  bytecode: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  has: "5b6001546001600160a01b03163660008037600080366000845af4"
  says: "the fallback delegate-calls the address stored in slot 1"
  for: [proxy_of]
- id: "slot1"
  storage: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  slot: "0x1"
  is: "0x000000000000000000000000662720be41289dbd6a1d574be7202f1e3487d216"
  says: "slot 1 holds the implementation"
  for: [proxy_of]
- id: "impl"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "implementation()(address)"
  is: "0x662720bE41289Dbd6a1D574bE7202F1e3487D216"
  says: "the proxy reports its implementation"
  for: [proxy_of]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-bf151b7b-rotate-signer-before-migrating
---

## What happens

This bridge holds about 59.5 million DERI and pays them on claims its one stored key signed with ECDSA. A quantum attacker who derives that key can sign itself claims for all of them.

## Evidence

- [Unverified code](https://etherscan.io/address/0x662720be41289dbd6a1d574be7202f1e3487d216#code): claim recovers the signer with ecrecover and refuses any other than the stored one.
- The [admin](https://etherscan.io/address/0x716ca912728505438eeb118db014104cc74e6f0d) is a multisig of four that can set new code and a new signer with three confirmations.

## Reviewer notes

### Mechanism

Unverified code. The proxy delegates to the implementation in slot 1. claim rebuilds an EIP-712 digest with the caller, marks it used, recovers the signer with ecrecover and compares it with the stored signer; then it transfers DERI to the caller. setSigner and setImplementation require the admin, a multisig that needs three of its four admins. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by a live multisig.

### Checks

- eth_getCode at block 26,700,000: 838 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,700,000: 0x716ca912728505438eeb118db014104cc74e6f0d
- Sourcify and Etherscan for 0xbf151b7be7208afb5f13040a2308bb84b55f5044: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: minting: allowMintBurn is false, so claims pay from the balance.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
