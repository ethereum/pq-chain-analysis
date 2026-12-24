---
id: contract-d9f0a713-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this own-key-only logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd9f0a713c78511aaa98554ab43d2451472b306ff#code
  proxy_of: 
  copies: 14
  family: '0x562c8264d02c6897c6965f96ead730dc6dac83564c9e6beacae1bc528b1ec8ec'
  upgradeable: 
  admin: 
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: "delegation"
  target: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  is: "contract"
  bytes: 2303
  says: "the delegate is a 2303-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "60a01b031630149056"
  says: "the recovery goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "entrypoint"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "4337084d9e255ff0702461cf8895ce9e3b5ff108"
  says: "the delegate names the EntryPoint v0.8 address as a constant in its code"
  for:
  - notes
- id: "prec"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "60015afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-validate"
  selector: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)"
  says: "the delegate validates ERC-4337 operations"
  for:
  - what
  - notes
- id: "sel-1271"
  selector: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  fn: "isValidSignature(bytes32,bytes)"
  says: "the delegate answers ERC-1271 signature checks"
  for:
  - what
  - notes
- id: "simgate"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "336100e457"
  says: "the unsigned batch function jumps to the InvalidSender revert whenever the caller is not zero"
  for:
  - notes
- id: "valcall"
  bytecode: "0xb186bee71b0e12d0c6909e50296c349d15441799"
  has: "7f0000000000000000000000008c80e4d123e1a9e787b74a150d3220dabf3277076001600160a01b03165af1"
  says: "the relayed batch calls the validator fixed in the logic before running the calls"
  for:
  - what
  - evidence-2
  - notes
- id: "valcaller"
  bytecode: "0x8c80e4d123e1a9e787b74a150d3220dabf327707"
  has: "33610c4e56"
  says: "the validator checks a signature against CALLER, the account itself"
  for:
  - what
  - evidence-2
  - notes
- id: "valsigner"
  bytecode: "0x8c80e4d123e1a9e787b74a150d3220dabf327707"
  has: "5b60015490939084906001600160a01b0316610c4e56"
  says: "the validator checks the other signature against its stored co-signer"
  for:
  - notes
- id: "valself"
  bytecode: "0x8c80e4d123e1a9e787b74a150d3220dabf327707"
  has: "5b6001600160a01b03908116911603610c8557565b604051638baa579f60e01b8152600490fd"
  says: "the validator reverts InvalidSignature unless a recovered address is the expected one"
  for:
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: "5187726463173900"
  says: "the account holds 0.005188 ETH"
  for:
  - evidence-3
- id: "nonce"
  nonce: "0xd9f0a713c78511aaa98554ab43d2451472b306ff"
  is: 13
  says: "the account has sent 13 transactions"
  for:
  - evidence-3
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: At 26,664,900, delegate 0xb186bee7 equals 0xa845c743 except its validator 0x8c80e4d1, which equals 0x380ff867 except the domain separator and checks the second signature against CALLER."
  claims: "c5ada195119413aebc77eda4a2efdc4c0bb5ee214b7149dcedb398bd98d87b0d"
related: []
---

## What happens

This account delegates through EIP-7702 to logic in which every path that moves value needs the account's own signature; relayed batches also need a co-signer's. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xb186bee71b0e12d0c6909e50296c349d15441799#code) recovers the signer through the 0x01 precompile and goes on only when it equals the account's own address.
- Its relayed batch runs only after the [fixed validator](https://etherscan.io/address/0x8c80e4d123e1a9e787b74a150d3220dabf327707#code) checks a signature that recovers to the caller, the account itself.
- This [account](https://etherscan.io/address/0xd9f0a713c78511aaa98554ab43d2451472b306ff) delegates to that code, has sent 13 transactions and holds 0.005188 ETH.

## Reviewer notes

### Mechanism

The delegate (2,303 bytes, no verified source) is an ERC-4337 account: validateUserOp checks the caller against the EntryPoint (0x4337084d...f108, a constant in the code) and recovers the operation's signer through the 0x01 precompile, going on only when it equals ADDRESS; isValidSignature does the same for a hash. Anyone may submit a relayed batch (0x9265bb9d, deadline checked against the block time); it runs the calls with value only after the fixed validator 0x8c80e4d1 returns, and the validator reverts unless one signature recovers to its stored co-signer and the other to CALLER, the account itself, over a digest binding the chain, the account, a nonce, the deadline, the validator and every call. Its owner can replace the co-signer and its operator can pause it; neither can move the account's value. The unsigned batch 0xf0513f6e reverts for any non-zero caller. No stored key replaces the account's own. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account cannot authorize anything.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (14) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-20: #3776 (second reader): the relayed batch 0x9265bb9d moves value, gated by the fixed validator 0x8c80e4d1; read from its bytecode, it needs the account's own signature (CALLER) plus a stored co-signer's. The validator is instruction-identical to 0x380ff867 (contract-ab7edba8) except its domain separator; corrections: the EntryPoint is a constant, and the relayed path is named.
- 2026-12-20: #3867: full-history public Xatu type-4 authorizations since Pectra; 41 authorities, 14 still delegating at block 26,668,129; the copies list published.
