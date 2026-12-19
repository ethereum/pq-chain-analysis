---
id: contract-f50f89c2-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this relayer logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xf50f89c2eb601971982d4d9e130b0f34cab3843c"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf50f89c2eb601971982d4d9e130b0f34cab3843c#code
  proxy_of: 
  copies: 29
  family: '0x1aeda84cd641886f0679db16538a339be62ea2d2118caa49a07ca55cfbba0f7a'
  upgradeable: 
  admin: 
value:
  usd: 0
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
  code: "0xf50f89c2eb601971982d4d9e130b0f34cab3843c"
  is: "delegation"
  target: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  is: "contract"
  bytes: 5534
  says: "the delegate is a 5534-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  has: "5073ffffffffffffffffffffffffffffffffffffffff81163014155b15610a6257"
  says: "the batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "self"
  bytecode: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  has: "5050565b3373ffffffffffffffffffffffffffffffffffffffff7f00000000000000000000000085719a6c0524d0b30bc9e97fa32b89456201b1ee16146107bc57"
  says: "the batch goes on only when the caller is the stored Batcher"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-batch"
  bytecode: "0x85719a6c0524d0b30bc9e97fa32b89456201b1ee"
  has: "63869a6b12"
  says: "the delegate dispatches selector 0x869a6b12"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xf50f89c2eb601971982d4d9e130b0f34cab3843c"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xf50f89c2eb601971982d4d9e130b0f34cab3843c"
  is: 1
  says: "the account has sent 1 transactions"
  for:
  - evidence-2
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
reviews: []
related: []
---

## What happens

This account delegates through EIP-7702 to relayer logic that runs a batch only when the stored Batcher calls it and the signature recovers the account itself. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x85719a6c0524d0b30bc9e97fa32b89456201b1ee#code) accepts its batch only from the stored Batcher and only when the recovered signer equals the account's own address.
- This [account](https://etherscan.io/address/0xf50f89c2eb601971982d4d9e130b0f34cab3843c) delegates to that code, has sent 1 transactions and holds no ETH.

## Reviewer notes

### Mechanism

The delegate (5,534 bytes, no verified source) exposes one signed batch entry point (0x869a6b12): it requires the caller to be the Batcher (0x85719a6c...1ee, returned by BATCHER()), recovers the batch's signer through the 0x01 precompile and goes on only when it equals ADDRESS. The only CALL is in the batch loop after both checks. A second entry point (0x42a24a24) loops over items and calls their targets with selector 0x869a6b12, so it cannot move value on its own; a digest helper (0x02a3af55), nonce() and the receiver hooks complete the code. No stored key and no ERC-1271 call stand beside the recovery. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the batch cannot run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (29) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
