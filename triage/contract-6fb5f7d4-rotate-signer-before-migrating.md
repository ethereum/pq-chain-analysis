---
id: contract-6fb5f7d4-rotate-signer-before-migrating
format: 2
title: "Account's signed path stops when its owner's account takes code"
status: candidate
severity: INFORMATIONAL
justification: "The owner can still withdraw its tokens and ETH directly; only the signed path stops if the owner takes real code."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/910300fb2e0be37fefa905793d3d1fca684772f66f425e0fbc3fa6a397dbc963.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Use the direct emergencyWithdraw call, or move to logic whose key can be rotated, before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  has: "3ba2699d331c7ea2f26b80a52df39ec2a86444a0"
  says: "the runtime code carries the signer address 3ba2699d331c7ea2f26b80a52df39ec2a86444a0"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000003ba2699d331c7ea2f26b80a52df39ec2a86444a0"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: direct-owner
  call: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0"
  is: "0x"
  says: "the owner's direct emergencyWithdraw call succeeds at the block"
  for: [what, evidence-2, justification, action]
- id: direct-stranger
  call: "0x6fb5f7d48aa92053e3cb08f89b5e23e1d872b392"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x23295f0e"
  says: "the same emergencyWithdraw call from a stranger reverts with 0x23295f0e"
  for: [what, justification]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validation compares with the embedded owner key, the owner's direct emergencyWithdraw succeeds and a stranger's is refused; the NFT question is stated and the card stays a candidate"
  claims: "37d3de0590e249a7fd2e68c8a1dd4a0ef0b2ec554e6aaa79c583bc9a9f02d2f4"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts only the fixed owner key. The owner can call emergencyWithdraw to move the account's tokens and ETH out directly; if the owner's account takes real code, only the signed path stops.

## Evidence

- [validateUserOp](code/910300fb2e0be37fefa905793d3d1fca684772f66f425e0fbc3fa6a397dbc963.sol) recovers the signature with ecrecover and compares it with the owner key fixed in the runtime code.
- owner() returns the fixed key [0x3ba2…44a0](https://etherscan.io/address/0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0) at the block; the owner's emergencyWithdraw call succeeds.
- [The owner account](https://etherscan.io/address/0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0x3ba2699d331c7ea2f26b80a52df39ec2a86444a0 embedded in the runtime code; owner() returns the same address. The owner can call emergencyWithdraw(address,address) at selector 0x6382d9ad directly to transfer the account's token balance and ETH to a recipient; a call from the owner succeeds and the same call from a stranger reverts with 0x23295f0e. Under EIP-8151 the recovery returns no address once the owner's account has real code, so the signed ERC-4337 path stops; the direct withdrawal stays open, so nothing locks. The signer is not the sender of the user operation, so a vouch from its account does not cover the check.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key and getter were read at the block.
- The owner's direct call and a stranger's refusal were checked at the block.

### Questions

- emergencyWithdraw (0x6382d9ad) sends the account's ETH and one ERC-20 token's balance per call. The code also accepts ERC-721 and ERC-1155 tokens (0x150b7a02, 0xbc197c81, 0xf23a6e61), and in the decompiled code execute (0xb61d27f6) is open only to the EntryPoint, while executeCall (0x9e5d4c49) needs an allow-list entry for the caller. Whether the account holds any such token, which would leave only through the signed path, is not established here, so "nothing locks" is not shown.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: re-read under "Choosing between patterns" step 3; the owner can act by a direct call, so the card is PQ-19.
- 2026-12-20: #3851: checked by a second reader; kept a candidate with the question above.
