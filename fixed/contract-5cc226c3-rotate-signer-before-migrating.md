---
id: contract-5cc226c3-rotate-signer-before-migrating
format: 2
title: Hashflow pool's quote signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Trades stop only if the quote signer moves to real code; the pool's creator can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  project: hashflow
  code: bytecode
  code_url: https://etherscan.io/address/0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5#code
  copies: 3
  family: 168c8f95e89b0c062673462bf8a6138c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the quote signer through the factory's updateSigner, from the pool creator's account, before that
  signer's account takes real code.
evidence_level: bytecode
checks:
- id: team
  call: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  fn: name()(string)
  is: Hashflow Pool
  says: the contract names itself a Hashflow pool on chain
  for:
  - project
  - what
- id: ecrecover
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 608301879052608083018690529251909260019260a0808201937fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe081019281900390910190855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: trade
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 600854604080516020601f86018190048102820181019092528481526001600160a01b0390921691611531918690869081908401838280828437600092019190915250869392505063ffffffff612996169050565b6001600160a01b03161461158c576040805162461bcd60e51b815260206004820152601c60248201527f48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: the trade path loads the signer from slot 8, recovers the quote signature and reverts with 'Invalid signer'
    when they differ
  for:
  - evidence-1
  - justification
  - what
- id: router
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 336000908152600d602052604090205460ff16
  says: the trade path first requires the caller to be marked in the authorized-router mapping
  for:
  - what
- id: signer-slot
  storage: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  slot: '0x8'
  is: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  says: the stored signer is 0xbc9c...0fb4
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  is: empty
  says: the signer has no code today, so its quotes still recover
  for:
  - what
- id: no-1271
  selector: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool has no ERC-1271 path
  for:
  - what
- id: upd-guard
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 5b600a546001600160a01b031633146122b8576040
  says: the pool's updateSigner requires the caller to be the address in slot 10
  for:
  - action
  - evidence-1
  - justification
- id: upd-store
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 5b600880547fffffffffffffffffffffffff0000000000000000000000000000
  says: updateSigner then writes the new signer into slot 8
  for:
  - action
  - justification
- id: upd-msg
  bytecode: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  has: 48617368666c6f77506f6f6c3a204465706c6f796572206d75737420626520666163746f72792061646472657373
  says: the guard's revert text says the caller must be the factory
  for:
  - evidence-1
- id: factory-slot
  storage: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  slot: '0xa'
  is: '0x86054bffae91d4e203edee43139fdb46972a91a6'
  says: slot 10 holds the factory 0x86054bff...91a6
  for:
  - evidence-1
- id: f-upd-caller
  bytecode: '0x86054bffae91d4e203edee43139fdb46972a91a6'
  has: 5b336000908152600160209081526040918290
  says: the factory's updateSigner reads the list of pools kept for its caller
  for:
  - action
  - justification
- id: f-upd-call
  bytecode: '0x86054bffae91d4e203edee43139fdb46972a91a6'
  has: ffffffffffffffffffffff1663a7ecd37e
  says: the factory calls updateSigner on each pool in that list
  for:
  - action
  - justification
- id: f-pools-len
  storage: '0x86054bffae91d4e203edee43139fdb46972a91a6'
  slot: '0x0eb6f7db36c5d5e59a3a580b15498114b91aebe572bf7f6d1f41e52fa0987a13'
  is: '0x1'
  says: the creator 0x2150dd46...e83e has one pool in the factory's list
  for:
  - action
  - justification
- id: f-pools-0
  storage: '0x86054bffae91d4e203edee43139fdb46972a91a6'
  slot: '0x564b64f785a96d2aa36248e97ae06d56cad47722d345be0e64b3950428e47cce'
  is: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  says: that pool is this address
  for:
  - action
  - justification
- id: creator-eoa
  code: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  is: empty
  says: the creator is an account without code
  for:
  - action
- id: creator-live
  nonce: '0x2150dd462b496bd5e4a37b5411c13319427be83e'
  min: 986
  says: the creator has sent 986 transactions, so its key is in use
  for:
  - action
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: portfolio
  call: '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  fn: getPortfolio()(address[])
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool lists USDC as its only asset
  for:
  - what
- id: usdc0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5'
  is: 0
  says: the pool holds no USDC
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
- who: r-5cc226c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashflow Pool (unverified): both trade paths fill only when the quote''s ECDSA signature recovers
    to the stored signer (slot 8 and mapping 14), no ERC-1271 path; the pool''s creator, a live EOA, can replace
    the signer through the factory''s updateSigner: migration notice, INFORMATIONAL (PQ-17), down from the study''s
    LOW. It holds nothing at the block; a router is authorized to trade. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade/upd-guard/factory-slot/f-pools checks hold; disassembly shows slot 8 written only at 0x1dc0 and 0x22b9, both behind caller == slot 10 (factory), so the creator can rotate"
  claims: "65571224f55d22259a9b1ae4ba5be356cbbe2eab37e6253f290705ca1e94dbd4"
related: []
---

## What happens

This Hashflow pool fills a router's trade only if the quote's ECDSA signature recovers to its stored signer key. If that signer's account takes real code, every quote fails; an EIP-7702 delegation keeps working. The pool holds no ETH and no USDC, its one listed asset.

## Evidence

- The pool's [bytecode](https://etherscan.io/address/0x5cc226c3bdeedd9bce0297c79b66c500f93c32c5#code) compares the recovered quote signer with its stored signer; only its factory may replace that key.

## Reviewer notes

### Mechanism

Unverified bytecode. The trade function first requires the caller to be marked in an authorized-router mapping (storage slot 0x0d, else 'Invalid sender'), then loads the signer from slot 8, recovers the quote signature with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all gas) and requires equality, else 'Invalid signer'. A second branch compares the recovered address with the signer copy kept in nonce words (mapping slot 0x0e); words 0-9 hold the same signer at the block. The liquidity path that also checks slot 8 requires a public pool, and publicPool() is false. updateSigner(address) on the pool requires msg.sender == slot 10 (the factory, 'Deployer must be factory address'), writes slot 8 and resets words 0-9 to the new signer. The factory's updateSigner(address) reads the caller's list of pools (mapping slot 1 keyed by msg.sender) and calls updateSigner on each; the creator 0x2150dd46...e83e has this pool in its list and is an EOA with nonce 986. The signer 0xbc9c...0fb4 is an EOA with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the pool's code, and the recovered address is compared directly.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas.
- Ruled out: the two other pools of the same factory (0xc9da4f66...11bf and 0x966677928878...26e9) run their own state and are separate rows; this card covers this address only.

### Questions

- Which routers are marked in the authorized-router mapping (slot 0x0d) at block 26,438,999? Only logs or a known router address show it, and the trade path is open only if one is marked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
