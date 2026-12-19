---
id: contract-25309635-rotate-signer-before-migrating
format: 2
title: Wanchain intent orders stop if a relayer operator moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator's account takes real code; the owner can register a new operator key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  project: wanchain
  code: bytecode
  code_url: https://etherscan.io/address/0x25309635fd36cf2a85712b5be4f38fa887e002cc#code
  proxy_of: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  copies: 4
  family: cea6b1c9cb0271e5702c6530a7f64712
  upgradeable: 'yes'
  admin: '0x42dcf4099d798478b66d697daf73bb4be9e8ad2e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace any registered relayer's operator key with setRelayer before that operator's account moves to real
  code.
evidence_level: bytecode
checks:
- id: ethmsg
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the order hash is prefixed as an Ethereum signed message before recovery
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 5b6000806000806116208686611c46565b9250925092506116308282611c9356
  says: the signer is recovered with the ECDSA library (tryRecover, then revert on an error)
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 5b6101408601516001600160a01b03908116600090815260066020526040902054919250828116911614610aa65760405162461bcd60e51b815260206004820152601f60248201527f42616e6b3a20696e76616c69642072656c61796572207369676e61747572650060448201526064016105aa56
  says: 'the recovered address must equal relayerOperator of the order''s relayer, else the call reverts with ''Bank:
    invalid relayer signature'''
  for:
  - evidence-1
  - justification
  - what
- id: intentsel
  selector: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  fn: intentRequest((uint8,uint256,uint256,uint256,address,address,address,uint256,address,uint256,address,uint256),bytes)
  says: intentRequest is in the code
  for:
  - notes
- id: setrelayer
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 5b6114da611af7565b6001600160a01b039283166000908152600560209081526040808320805460ff191694151594909417909355600690522080546001600160a01b0319169190921617905556
  says: setRelayer runs the owner check, then writes the relayer flag (slot 5) and the relayer's operator (slot
    6)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setrelayersel
  selector: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  fn: setRelayer(address,address,bool)
  says: setRelayer(address,address,bool) is in the code
  for:
  - notes
- id: onlyowner
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 5b33611b297f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b0316146110e257
  says: the owner check compares the caller with the owner in the OwnableUpgradeable slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  fn: owner()(address)
  is: '0x7521eda00e2ce05ac4a9d8353d096ccb970d5188'
  says: the owner at the block is 0x7521eda0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x7521eda00e2ce05ac4a9d8353d096ccb970d5188'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x7521eda00e2ce05ac4a9d8353d096ccb970d5188'
  min: 734
  says: the owner has sent at least 734 transactions, so its key is live
  for:
  - justification
- id: no1271
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: nolegacy1271
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: allgas
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the recovery precompile is given all remaining gas
  for:
  - notes
- id: frommsgsender
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 7f42616e6b3a2066726f6d206d757374206265206d73672e73656e646572
  says: an order's sender must be the caller
  for:
  - whose
- id: pull
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 5b610b3033308760e001518860c001516001600160a01b031661163a909392919063ffffffff1656
  says: the order's amount is transferred from the caller to the contract
  for:
  - whose
- id: initialized
  storage: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: gateway
  call: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  fn: wmbGateway()(address)
  is: '0x7280e3b8c686c68207acb1a4d656b2fc8079c033'
  says: the contract uses Wanchain's message gateway on Ethereum
  for:
  - project
- id: team
  ref: https://github.com/wandevs/xflows-api-demo/blob/4ed0df03d52b8f0c043e4203ca2265952fa28f14/docs/XFlows%20API%20Documents%20%28ZH%29%2025b2c274857b802c86dad0f2bd85769f.md#L607
  says: Wanchain's XFlows API documents name this address as the relayer in a QUiX intent order
  for:
  - project
  - what
- id: registeredmsg
  bytecode: '0xbbbbb181e89726659e86a702c236736f96eeb1da'
  has: 42616e6b3a2072656c61796572206d7573742062652072656769737465726564
  says: 'an order for a relayer that is not registered reverts with ''Bank: relayer must be registered'''
  for:
  - what
- id: isrelayerself
  call: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  fn: isRelayer(address)(bool)
  args:
  - '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  is: false
  says: this address, the relayer named in Wanchain's documented orders, is not registered here
  for:
  - what
- id: isrelayerbank
  call: '0x25309635fd36cf2a85712b5be4f38fa887e002cc'
  fn: isRelayer(address)(bool)
  args:
  - '0x4bbca1e55e99ff75a5f35152bafe110f15123ea3'
  is: false
  says: Wanchain's router 0x4bbca1e5 is not registered here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-25309635, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: no relayer appears registered (init set only owner and gateway, setRelayer never sent
    per Etherscan, isRelayer false for known candidates); the card should say the order path is dormant until the
    owner registers a relayer, and that the notice applies to operators the owner registers (the card was edited
    after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wanchain QUiX proxy (unverified implementation): intentRequest needs the registered relayer operator''s
    ECDSA signature; the live owner sets operators with setRelayer. No relayer known to be registered. PQ-17 migration
    notice, INFORMATIONAL from LOW; candidate. The refuter''s one point is now stated with checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode intentRequest compares the recovery with relayerOperator; setRelayer onlyOwner; isRelayer false for known candidates"
  claims: "ddeae056f925fe507620de88e97b13d2d3300eaa5c12da91fd18c7acd917f2bb"
related: []
---

## What happens

This Wanchain intent contract takes an order only if the operator the owner set for its relayer signs it with ECDSA. No relayer is known to be registered, so no order can be placed until the owner adds one. An operator whose account takes real code is refused; EIP-7702 delegation still works.

## Evidence

- [The unverified code](https://etherscan.io/address/0xbbbbb181e89726659e86a702c236736f96eeb1da#code) recovers the order's signer and reverts with "Bank: invalid relayer signature" unless it is the relayer's operator.
- [setRelayer](https://etherscan.io/address/0x25309635fd36cf2a85712b5be4f38fa887e002cc#code), callable by the owner only, sets a relayer's operator key.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xbbbbb181 (unverified). intentRequest (selector 0x0eef8eaf) takes an order struct and a signature; it requires from == msg.sender, isRelayer[order.relayer] ('Bank: relayer must be registered') and a matching nonce, hashes the order with the Ethereum signed-message prefix (bytes at 0x9f8), recovers the signer with OpenZeppelin ECDSA.recover (tryRecover then throwError, bytes at 0x1610), and compares it with relayerOperator[order.relayer] (mapping slot 6, field at offset 0x140; bytes at 0xa31), reverting with 'Bank: invalid relayer signature' otherwise. It then pulls the order's amount from the caller (bytes at 0xb08) or takes it as ETH. setRelayer(relayer, operator, enabled) (bytes at 0x14d2) is guarded by onlyOwner (bytes at 0x1af7, the OwnableUpgradeable ERC-7201 slot) and writes isRelayer (slot 5) and relayerOperator (slot 6). owner() is 0x7521eda0, an account without code that has sent 734 transactions. The recovery staticcall forwards all gas (GAS before STATICCALL), so no gas amount is fixed. setRelayer emits no event, so a node cannot list registered relayers; isRelayer is false for this address and for 0x4bbca1e5.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile is given all remaining gas (GAS then STATICCALL at 0x1e8e).
- Ruled out: a direct path for the relayer without a signature: intentRequest always checks the operator signature; setRelayer replaces the key but performs no order.
- Ruled out: unused implementation: this address is the initialized proxy (initialized version 1, owner set), not the implementation.
- Ruled out: the order path closed for good: no relayer is known to be registered, but the live owner can register one with setRelayer, so it stays a notice for any operator it registers. 0x4bbca1e5 (same owner) registers this address as a relayer; that is its own row.

### Questions

- Is any relayer registered here at block 26,438,999? setRelayer emits no event and the initializer sets only the owner and the gateway; isRelayer is false for this address and for 0x4bbca1e5.
- Who would hold a registered relayer's operator key: Wanchain or independent solvers?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
