---
id: contract-102dcde9-wallet-owner-keys
format: 2
title: Quantum computer could forge the ECDSA keys that control this wallet
status: confirmed
severity: MEDIUM
justification: Forging the ECDSA owner key runs any call from the account; the owner can move the funds to a post-quantum
  wallet.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  code: bytecode
  code_url: https://etherscan.io/address/0x102dcde965cf5001841466a8c0de000b048c0fa8#code
  copies: 2
  family: f7642b9e8c060a69c038b455f5cd686b
  admin: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Replace the owner's ECDSA key and move the account's delegation to post-quantum logic, or move its funds
  to a post-quantum wallet.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  is: delegation
  target: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  says: the account's code is an EIP-7702 delegation to 0xaf849d53
  for:
  - evidence-1
  - what
- id: nonce
  nonce: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  is: 1
  says: the account has nonce 1, from the EIP-7702 authorization its own key signed
  for:
  - what
- id: owner
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  fn: owner()(address)
  is: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  says: owner() returns the stored owner 0xe39a0196
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  slot: '0x0'
  is: '0x000000000000000000000000e39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  says: slot 0 holds the owner address
  for:
  - what
- id: owner-code
  code: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: empty
  says: the owner is an account without code (an EOA key)
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: 2
  says: the owner has sent two transactions, so its public key is on chain
  for:
  - justification
  - what
- id: exec-owner
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xd9fe9810000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: 0x
  says: the owner's execute call (0xd9fe9810) runs a call from the account and succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xd9fe9810000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xc32d1d76'
  says: the same execute call from another address reverts NotExecutor
  for:
  - evidence-2
- id: owner-exec-check
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614158015610ff75750610fc7610bd9565b73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614155b15
  says: the execute path compares the caller with slot 2 (executor) and with owner(), reverting when neither matches
  for:
  - what
- id: recover
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5f6001888386866040515f81526020016040526040516116ad949392919061263f565b6020604051602081039080840390855afa
  says: the signed call recovers its signer with a STATICCALL to the ecrecover precompile (0x01) forwarding all
    gas
  for:
  - action
  - evidence-3
  - what
- id: self-compare
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610400576040517f8baa579f00000000000000000000000000000000000000000000000000000000
  says: the recovered address is compared with ADDRESS (the account itself); a mismatch reverts InvalidSignature
  for:
  - action
  - evidence-3
  - what
- id: badsig
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x0a6a49d80000000000000000000000000000000000000000000000000000000000000060ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f2d6b75efd7b4f01dceba49f5e997e95dbcb8a755fba9f99e45c41b7a137784658fd6610011c5401813f24f09122d4f2fe81828a924326c3c1bb70a94774a04b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: a valid ECDSA signature over the contract's digest that recovers to another address is refused InvalidSignature
  for:
  - evidence-3
  - what
- id: digest
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x1f5a67e90000000000000000000000000000000000000000000000000000000000000040ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x3f6512222095e0f3d593aa3b8bff0f45ed064f289a8d3676641acc6534853761'
  says: the digest the contract computes for the empty batch, max deadline and slot-4 nonce 1
  for:
  - evidence-3
- id: set-dest
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xf0475791000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: 0x
  says: the owner can set the sweep destination
  for:
  - notes
- id: set-dest-other
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xf0475791000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: another address cannot set the sweep destination
  for:
  - notes
- id: transfer-owner
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: 0x
  says: the owner can start transferring ownership to another address
  for:
  - action
  - justification
- id: transfer-other
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: another address cannot transfer ownership
  for:
  - notes
- id: sweep-dest-required
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x6ea056a900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x71cce4ab'
  says: sweep reverts while sweepDestination is zero; only the owner sets it
  for:
  - notes
- id: sweep-dest
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  fn: sweepDestination()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: sweepDestination is zero at the block
  for:
  - notes
- id: exec-slot
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  fn: executor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the executor slot is zero at the block
  for:
  - notes
- id: pending-slot
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pending owner slot is zero at the block
  for:
  - notes
- id: nonce-slot
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  fn: nonce()(uint256)
  is: 1
  says: 'the account''s storage nonce is 1: one sponsored call has run'
  for:
  - notes
- id: no-1271
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 1626ba7e
  absent: true
  says: the delegate code has no ERC-1271 selector
  for:
  - notes
- id: no-1271b
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 0b135d3f
  absent: true
  says: no legacy ERC-1271 selector either
  for:
  - notes
- id: no-upgrade
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: upgradeTo(address)
  absent: true
  says: the delegate code has no upgrade function
  for:
  - notes
- id: sel-sponsored
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: executeSponsored((address,uint256,bytes)[],uint256,bytes)
  says: the delegate has the executeSponsored selector
  for:
  - what
- id: sel-exec
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: execute((address,uint256,bytes)[])
  says: the delegate has the execute selector
  for:
  - notes
- id: sel-owner
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: owner()
  says: the delegate has the owner() getter
  for:
  - notes
- id: sel-transfer
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: transferOwnership(address)
  says: the delegate has transferOwnership
  for:
  - notes
- id: sel-sweep
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: sweep(address,uint256)
  says: the delegate has sweep
  for:
  - notes
- id: sel-setdest
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: setSweepDestination(address)
  says: the delegate has setSweepDestination
  for:
  - notes
- id: sel-accept
  selector: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  fn: acceptOwnership()
  says: the delegate has acceptOwnership
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  is: '0'
  says: the account holds 0 ETH at the block
  for:
  - notes
- id: logic-code
  code: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  is: contract
  bytes: 10119
  says: the delegate is a 10,119-byte contract, unverified at the block
  for:
  - what
- id: owner-getter
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b5f5f73ffffffffffffffffffffffffffffffffffffffff165f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614610c53575f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff16610c55565b305b905090
  says: owner() reads slot 0 and returns address(this) when it is zero
  for:
  - notes
- id: nonce-getter
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b6004548156
  says: nonce() reads slot 4
  for:
  - notes
- id: executor-getter
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff168156
  says: executor() reads slot 2
  for:
  - notes
- id: pending-getter
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b60015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff168156
  says: pendingOwner() reads slot 1
  for:
  - notes
- id: sweepdest-getter
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b60035f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff168156
  says: sweepDestination() reads slot 3
  for:
  - notes
- id: domain
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b5f7f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f7f96e6e78822391813ff7d8d158046148039a355a6c1dc7bac08cb54ceeb6503d47fc89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc6463060405160200161192b959493929190612700565b6040516020818303038152906040528051906020012090509056
  says: the EIP-712 domain hashes the name SmartAccount, version 1, chain id and address(this)
  for:
  - notes
- id: typehash-batch
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b507f33e3d506a87a0221b2504794f6f14490cb91b21416e80af0c3edcbb0c7fe5a4881604051602001611506919061252d565b60405160208183030381529060405280519060200120
  says: the signed struct is Batch(Call[] calls,uint256 nonce,uint256 deadline)
  for:
  - notes
- id: typehash-call
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 9085b19ea56248c94d86174b3784cfaaa8673d1041d6441f61ff52752dac8483
  says: each call is hashed as Call(address to,uint256 value,bytes data)
  for:
  - notes
- id: sweep-slot
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5b5f60035f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1690505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603610715576040517f71cce4ab00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b
  says: sweep reads sweepDestination from slot 3 and reverts NoSweepDestination when it is zero
  for:
  - notes
- id: sweep-xfer
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5f8573ffffffffffffffffffffffffffffffffffffffff1663a9059cbb85846040518363ffffffff1660e01b8152600401610954929190611fa8565b6020604051808303815f875af1
  says: sweep transfers a token to sweepDestination with transfer(address,uint256)
  for:
  - notes
- id: sweep-eth
  bytecode: '0xaf849d53668ae1f683f77d4410ecf53ad78bc383'
  has: 5f47905082811161075a575050610a43565b5f83826107679190611e69565b90505f8373ffffffffffffffffffffffffffffffffffffffff168260405161078e90611ec9565b5f6040518083038185875af1
  says: sweep sends ETH to sweepDestination with CALL
  for:
  - notes
- id: exec-fail
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0xd9fe9810000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000102dcde965cf5001841466a8c0de000b048c0fa8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000004deadbeef00000000000000000000000000000000000000000000000000000000'
  from: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  reverts_with: '0x5c0dee5d'
  says: 'the owner''s execute runs the call it is given: a failing call reverts CallFailed'
  for:
  - what
- id: set-exec
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x1c3c0ea8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819'
  is: 0x
  says: the owner can set the executor
  for:
  - notes
- id: set-exec-other
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x1c3c0ea8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: another address cannot set the executor
  for:
  - notes
- id: accept-other
  call: '0x102dcde965cf5001841466a8c0de000b048c0fa8'
  data: '0x79ba5097'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x1853971c'
  says: acceptOwnership is refused to anyone but the pending owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-102dcde9, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: replacing the stored owner key (transferOwnership/acceptOwnership) does not remove the
    account''s own-key path; executeSponsored compares the recovered signer with ADDRESS, not owner(), so a forged
    account key still runs any call from the account. The action should also tell the account to migrate its EIP-7702
    delegation to post-quantum logic, or say to move the funds. (the card was edited after this answer)'
- who: reader-166, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: 0x102dcde9 is an EOA whose code is an EIP-7702 delegation to unverified 10,119-byte wallet logic
    0xaf849d53; the logic stores owner 0xe39a0196 (an EOA, nonce 2) in slot 0 and has executeAsExecutor (owner or
    executor only) running arbitrary calls from the account, plus executeSponsored whose ecrecover must recover
    to the account itself. Moved from 7702-own-key-only (PQ-20) to wallet-owner-keys (PQ-12), MEDIUM candidate (bytecode
    evidence): a stored ECDSA owner can run any call from the account, so the logic does not accept only the account''s
    own key; a quantum computer could forge either the owner key or the account''s own key. The account holds 0
    ETH and no priced tokens at the block; the owner can replace its key and the account can move its delegation
    to post-quantum logic or move funds. Reader correction after the refuter''s objection: the action now also says
    to move the account''s delegation to post-quantum logic or move the funds, because replacing the stored owner
    key leaves the account''s own-key executeSponsored path. Wording fix: the sweep check id is now sweep-dest-required,
    says changed to ''sweep reverts while sweepDestination is zero; only the owner sets it'', and the ruled-out
    line now says the owner sets a destination; verify_card re-run for the changed card.'
- who: "reader-166"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The EIP-7702 delegation, stored EOA owner (nonce 2) and own-key ecrecover to ADDRESS are read at the block; the owner runs calls from the account and no ERC-1271 path exists."
  claims: "6bc22a840eec8f76cafb24252dd439e8126740b43bee934b1b386794eb4cfcf2"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's facts, bytecode and node calls hold on the re-run checks after the unbacked header clauses were dropped."
  claims: "95a9a98b04a8115acdfea46f994a6324d7ebd0396b69a748c70b1ddce30f1575"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored owner's execute runs any call and others are refused; the signed call recovers with ecrecover and accepts only the account itself; both keys are plain and the owner can hand over."
  claims: "33cb11118d0c4a41ee99310a53b20bf3492607765218a517f50870a1c95ff77e"
related: []
---

## What happens

This account runs wallet logic by an EIP-7702 delegation. Its stored owner and the account's own key are ECDSA keys: the owner can run any call from the account, and the own key signs sponsored calls. A quantum computer could forge either key and take control of the account.

## Evidence

- The [wallet logic](https://etherscan.io/address/0xaf849d53668ae1f683f77d4410ecf53ad78bc383#code) is unverified code; the account delegates to it by EIP-7702.
- The [owner](https://etherscan.io/address/0xe39a01969bbefd442a1b5d8d6ca3c10f16c7c819#code) has no code; its execute call runs a call from the account, and another caller is refused.
- [The signed call](https://etherscan.io/address/0xaf849d53668ae1f683f77d4410ecf53ad78bc383#code) recovers the signer with ecrecover and requires the account itself; a valid signature from another key is refused.

## Reviewer notes

### Mechanism

0x102dcde9 is an EOA whose code is the EIP-7702 delegation indicator to 0xaf849d53 (10,119 bytes, unverified; read in bytecode). On the account the delegate's storage is slot 0 owner, slot 1 pendingOwner, slot 2 executor, slot 3 sweepDestination, slot 4 nonce. owner() returns slot 0 unless it is zero, then address(this); at the block slot 0 is 0xe39a0196, an account without code with nonce 2. The function at selector 0xd9fe9810 (execute of (address,uint256,bytes)[]) requires msg.sender to be the executor (slot 2) or owner(), then runs each call with CALL from the account; a failing call reverts CallFailed. transferOwnership(address), setExecutor(address) and setSweepDestination(address) require msg.sender == owner(); acceptOwnership() requires msg.sender == pendingOwner and makes it owner. sweep(address,uint256) is open to anyone and sends ETH or a token to sweepDestination, which is zero at the block. executeSponsored((address,uint256,bytes)[],uint256,bytes) checks the deadline, hashes Batch(Call[] calls,uint256 nonce,uint256 deadline) under the EIP-712 domain SmartAccount/1/chainId/address(this) with the slot-4 nonce, recovers via the 0x01 precompile forwarding all gas, requires the recovered address to equal address(this), increments the nonce and runs the calls; execute(calls) requires msg.sender == address(this). At the block the storage nonce is 1 (one sponsored call has run), executor and sweepDestination are zero, and the account holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a PQ-20 own-key-only notice: a stored owner (0xe39a0196) stands beside the account's own key and can run any call from the account (owner, exec-owner, owner-exec-check), so the own key is not the only authority and nothing locks if the account took this logic as real code; as a 7702 delegation the own-key path keeps recovering under EIP-8151.
- Ruled out: an ERC-1271 path for a signer with code: the delegate code has neither isValidSignature selector (no-1271, no-1271b).
- Ruled out: a fixed gas amount on ecrecover: the call forwards all remaining gas (recover).
- Ruled out: another authority: executor is zero at the block (exec-slot) and only the owner sets it (set-dest-other, transfer-other); sweepDestination is zero (sweep-dest) and sweep reverts until the owner sets a destination (sweep-dest-required).
- Ruled out: an upgrade path in the logic: no upgradeTo selector (no-upgrade) and no DELEGATECALL; the account's own key can replace the delegation, which is the holder's migration.
- Ruled out: a fault usable today: none found; the only authorities are the stored owner and the account's own key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
