---
id: contract-21503ba1-7702-own-key-only
format: 2
title: Account accepts only its own key, so its signatures stop once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Validator accepts only the account's own key; once it takes real code its signature stops counting.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  code: verified
  code_url: https://etherscan.io/address/0x10f9d7e161f6eb528412d51571716f74000e4190#code
  copies: 16
  family: '0x64441ee675b1300c5324e51e0a544996a46a412f5a4bbd02f239974be88172bb'
  admin: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  is: delegation
  bytes: 23
  target: '0x10f9d7e161f6eb528412d51571716f74000e4190'
  says: the account's code is a 23-byte EIP-7702 delegation to the proxy 0x10f9d7e1
  for:
  - action
  - evidence-1
  - what
- id: implementation
  storage: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x08a407da03b0e35df678d40d6c3d8a4bd6580f97'
  says: the EIP-1967 implementation slot of the account holds 0x08a407da
  for:
  - action
  - evidence-1
  - what
- id: proxy-fallback
  source: '0x10f9d7e161f6eb528412d51571716f74000e4190'
  file: src/EIP7702Proxy.sol
  lines:
  - 120
  - 129
  has: let ok := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy's fallback delegatecalls the implementation in its EIP-1967 slot
  for:
  - evidence-1
- id: validator
  call: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  fn: validator()(address)
  is: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  says: the account's validator is 0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: typed-validator
  call: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  fn: getValidator(uint8)(address)
  args:
  - 2
  is: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  says: the account's validator mapping returns 0x0be74d82 for type 2
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  fn: owner()(address)
  is: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  says: the account's owner is the account itself
  for:
  - notes
- id: validator-accept
  call: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: '0x1626ba7e'
  says: called by X with X's signature over the hash and another sender argument, the validator returns the ERC-1271
    magic value
  for:
  - evidence-2
  - justification
  - what
- id: validator-reject
  call: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: '0xffffffff'
  says: the same signature from another caller is refused with 0xffffffff
  for:
  - evidence-2
  - justification
  - what
- id: validator-ecrecover
  bytecode: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  has: 6020600160805f60015afa
  says: the validator calls the ecrecover precompile at 0x01
  for:
  - evidence-2
- id: validator-prefix
  bytecode: '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07'
  has: 7b19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the validator hashes the digest with the eth_sign prefix before recovery
  for:
  - evidence-2
- id: impl-validator-call
  bytecode: '0x08a407da03b0e35df678d40d6c3d8a4bd6580f97'
  has: 63f551e2ee33
  says: the account logic calls isValidSignatureWithSender with its caller as the sender argument
  for:
  - evidence-2
- id: impl-userop-call
  bytecode: '0x08a407da03b0e35df678d40d6c3d8a4bd6580f97'
  has: 639c861707
  says: the account logic calls the validator's user-operation check 0x9c861707
  for:
  - notes
- id: own-1271
  call: '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x021e600c3b0ea6fa17a1d5910715f858bf2230c9c945ff7cffe9c6e185e5bc22e17faaa964f9c7f09d0767ae881b19dcdcf8f592d6be58420470e6cd1b8a7c0f451b'
  override:
    '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce':
      code: '0xef010010f9d7e161f6eb528412d51571716f74000e4190'
      stateDiff:
        '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc': '0x00000000000000000000000008a407da03b0e35df678d40d6c3d8a4bd6580f97'
        '0xd9d16d34ffb15ba3a3d852f0d403e2ce1d691fb54de27ac87cd2f993f3ec330f': '0x0000000000000000000000000be74d82a9808600f0fc4f4d7cabb8327a2dff07'
        '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927': '0x000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  is: '0x1626ba7e'
  says: a throwaway account given the same code and storage accepts its own key's signature
  for:
  - action
  - justification
  - what
  - whose
- id: other-1271
  call: '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x020906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b'
  override:
    '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce':
      code: '0xef010010f9d7e161f6eb528412d51571716f74000e4190'
      stateDiff:
        '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc': '0x00000000000000000000000008a407da03b0e35df678d40d6c3d8a4bd6580f97'
        '0xd9d16d34ffb15ba3a3d852f0d403e2ce1d691fb54de27ac87cd2f993f3ec330f': '0x0000000000000000000000000be74d82a9808600f0fc4f4d7cabb8327a2dff07'
        '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927': '0x000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  reverts: true
  says: the same throwaway account refuses the same hash signed by another key
  for:
  - justification
  - what
- id: own-userop
  call: '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042021e600c3b0ea6fa17a1d5910715f858bf2230c9c945ff7cffe9c6e185e5bc22e17faaa964f9c7f09d0767ae881b19dcdcf8f592d6be58420470e6cd1b8a7c0f451b000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  override:
    '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce':
      code: '0xef010010f9d7e161f6eb528412d51571716f74000e4190'
      stateDiff:
        '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc': '0x00000000000000000000000008a407da03b0e35df678d40d6c3d8a4bd6580f97'
        '0xd9d16d34ffb15ba3a3d852f0d403e2ce1d691fb54de27ac87cd2f993f3ec330f': '0x0000000000000000000000000be74d82a9808600f0fc4f4d7cabb8327a2dff07'
        '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927': '0x000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the throwaway account accepts a user operation signed by its own key
  for:
  - what
- id: other-userop
  call: '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042020906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  override:
    '0xd05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce':
      code: '0xef010010f9d7e161f6eb528412d51571716f74000e4190'
      stateDiff:
        '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc': '0x00000000000000000000000008a407da03b0e35df678d40d6c3d8a4bd6580f97'
        '0xd9d16d34ffb15ba3a3d852f0d403e2ce1d691fb54de27ac87cd2f993f3ec330f': '0x0000000000000000000000000be74d82a9808600f0fc4f4d7cabb8327a2dff07'
        '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927': '0x000000000000000000000000d05a3cdff5ac8a7eb8e5b53562ce0a28a48a72ce'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the throwaway account refuses a user operation signed by another key
  for:
  - notes
- id: caller-stub
  call: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x020906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b'
  override:
    '0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07':
      code: '0x337321503ba117e20b35f869a2303e88f3cbf4e8afc81415602b57631626ba7e60e01b60005260206000f35b63ffffffff60e01b60005260206000f3'
  is: '0x1626ba7e'
  says: with the validator stubbed to answer the magic value only when its caller is the account, the account returns
    the magic value
  for:
  - evidence-2
  - what
- id: account-userop-reject
  call: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021503ba117e20b35f869a2303e88f3cbf4e8afc8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042020906e5a6b04b9e3c235a2b815a32c91cd224de22cfcb09c22770758a589c41eb5caff8173afab85ff05471466b6628b5c06f6f73018e3fadc6a4dcddfed073c01b000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account's validateUserOp refuses a signature by another key
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  is: 957220194000
  says: the account holds 0.000000957220194 ETH
  for:
  - evidence-3
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  is: 816561
  says: the account holds 0.816561 USDT
  for:
  - evidence-3
  - whose
- id: nonce
  nonce: '0x21503ba117e20b35f869a2303e88f3cbf4e8afc8'
  is: 2
  says: the account has sent 2 transactions
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21503ba1, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating through EIP7702Proxy 0x10f9d7e1 to unverified logic 0x08a407da and validator
    0x0be74d82: the validator accepts only a signature recovering to the account itself (call checks with the delegation
    overridden on a throwaway account: own key accepted, another key and ERC-1271 code rejected). PQ-20 migration
    notice, INFORMATIONAL, liveness: if the account takes real code its own signature stops counting and it cannot
    send transactions; whether an executor module is installed (mapping at slot 2) is not read and stays a question,
    so the card does not claim the funds lock. The account holds 0.816561 USDT and 0.000000957 ETH. Keep the delegation
    or move to logic with another key. Verifier rejected the earlier unqualified funds-lock claim; rewrote title,
    justification, impact, action and What happens to state only what the checks prove, reworded the mechanism,
    and the verifier accepted; candidate (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm the 23-byte EIP-7702 delegation, a validator accepting only the account's own key, own/other 1271 and userOp tests, the USDT and ETH held, and no other finding for this address."
  claims: "65a0fe22c1d1de33dca2e1d0e25f705a4755a08250212c59839578575969f888"
related: []
---

## What happens

This EIP-7702 account runs modular logic whose validator accepts a signature only when it recovers to the account itself. EIP-8151 still recovers an EIP-7702 delegation, so its own key works today. If the account takes real code, its own signature stops counting and it cannot send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x21503ba117e20b35f869a2303e88f3cbf4e8afc8) is a 23-byte EIP-7702 delegation; its implementation slot holds [the account logic](https://etherscan.io/address/0x08a407da03b0e35df678d40d6c3d8a4bd6580f97#code) and its validator is set.
- [Validator code](https://etherscan.io/address/0x0be74d82a9808600f0fc4f4d7cabb8327a2dff07#code) recovers the signer with ecrecover and accepts only its caller's key; the account calls it, so only the account's own key passes.
- The [account](https://etherscan.io/address/0x21503ba117e20b35f869a2303e88f3cbf4e8afc8) holds 0.816561 USDT and 0.000000957 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation 0xef0100||0x10f9d7e1 (EIP7702Proxy, verified), whose fallback delegatecalls the implementation in its EIP-1967 slot, 0x08a407da (unverified). That implementation's validateUserOp (EntryPoint only) reads the first byte of the signature as a validator type, looks the validator up in the mapping at slot 1, and calls 0x9c861707(userOpHash, sig[1:]) on it; isValidSignature does the same with 0xf551e2ee(CALLER, hash, sig[1:]). The installed validator, 0x0be74d82 (type 2, also validator()), is stateless: it recovers the signer with ecrecover over an eth_sign-prefixed hash and returns success only when the recovered address equals its caller (CALLER). Because the account calls it, the caller is the account: only a signature that recovers to the account itself passes. owner() is the account itself; typed validators other than type 2 are not installed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another key: getValidator returns 0 for types 0, 1 and 3-8, owner() is the account itself, and a signature by another key is refused by the validator and by the account's validateUserOp (validator-reject, other-userop, account-userop-reject).
- Ruled out: a second ERC-1271 path: the account's isValidSignature calls the same validator (impl-validator-call) and refuses another key's signature (other-1271).
- Ruled out: the delegate address 0x10f9d7e1 as the subject: it is the verified EIP7702Proxy source that only delegatecalls the implementation in the EIP-1967 slot; the account 0x21503ba1 is in use (nonce 2) and holds the USDT.
- Ruled out: a fixed gas amount or a sender gas limit: the account forwards all remaining gas to the validator and the validator gives the ecrecover precompile all remaining gas, so nothing fails with nobody migrating.
- Ruled out: the validator 0x0be74d82 as the subject: it is stateless and holds nothing, and its check compares the recovered address with whoever calls it; the account is what calls it as itself.
- Ruled out: installed executors: the executor mapping at slot 2 cannot be enumerated from state alone and no logs were read; asked under Questions.
- Ruled out: funds lock: not claimed, because whether an executor module is installed (mapping at slot 2) was not read; the card states only that the account's own key stops counting.

### Questions

- Is any executor module installed on this account (the mapping at slot 2, ModuleInstalled events)? An installed executor could execute calls for the account after it takes real code, so its funds might not lock.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 16, every account on the delegate at block 26,438,999 (#3670).
